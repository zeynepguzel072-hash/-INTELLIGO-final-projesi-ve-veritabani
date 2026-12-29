using System;
using System.Drawing;
using System.Security.Cryptography;
using System.Text;
using System.Windows.Forms;
using MySqlConnector;

namespace oyun_yönetici
{
    public class GirisFormu : Form
    {
        // WampServer / phpMyAdmin game_db bağlantısı
        private const string Baglanti =
            "server=127.0.0.1;port=3306;database=game_db;uid=root;pwd=;SslMode=Disabled;AllowPublicKeyRetrieval=True;ConnectionTimeout=10;";

        public static string AktifKullanici = "";
        public static string AktifRol = "user";

        private readonly TextBox txtKullanici = new TextBox();
        private readonly TextBox txtSifre = new TextBox();

        public GirisFormu()
        {
            SuspendLayout();
            AutoScaleDimensions = new SizeF(96F, 96F);
            AutoScaleMode = AutoScaleMode.Dpi;

            Text = "INTELLIGO - Giriş";
            ClientSize = new Size(360, 390);
            FormBorderStyle = FormBorderStyle.FixedDialog;
            MaximizeBox = false;
            StartPosition = FormStartPosition.CenterScreen;
            BackColor = Color.FromArgb(28, 24, 52);
            ForeColor = Color.White;
            Font = new Font("Segoe UI", 10F);

            Controls.Add(new Label
            {
                Text = "INTELLIGO",
                Font = new Font("Segoe UI", 22F, FontStyle.Bold),
                AutoSize = true,
                Location = new Point(36, 25)
            });

            Controls.Add(new Label { Text = "Kullanıcı adı", AutoSize = true, Location = new Point(40, 100) });
            txtKullanici.SetBounds(40, 125, 280, 27);
            Controls.Add(txtKullanici);

            Controls.Add(new Label { Text = "Şifre", AutoSize = true, Location = new Point(40, 170) });
            txtSifre.SetBounds(40, 195, 280, 27);
            txtSifre.UseSystemPasswordChar = true;
            Controls.Add(txtSifre);

            Button btnGiris = ButonYap("Giriş yap", 260, Color.FromArgb(90, 95, 200));
            Button btnKayit = ButonYap("Kayıt ol", 315, Color.FromArgb(45, 40, 80));
            btnGiris.Click += (_, __) => GirisYap();
            btnKayit.Click += (_, __) => KayitOl();
            AcceptButton = btnGiris;

            ResumeLayout(false);
            PerformLayout();
        }

        private Button ButonYap(string yazi, int y, Color renk)
        {
            Button buton = new Button
            {
                Text = yazi,
                BackColor = renk,
                ForeColor = Color.White,
                FlatStyle = FlatStyle.Flat
            };
            buton.SetBounds(40, y, 280, 40);
            buton.FlatAppearance.BorderSize = 0;
            Controls.Add(buton);
            return buton;
        }

        // Şifre veritabanına düz yazı olarak kaydedilmez
        private static string Sifrele(string kullanici, string sifre)
        {
            byte[] tuz = Encoding.UTF8.GetBytes("intelligo:" + kullanici.ToLowerInvariant());
            using var kdf = new Rfc2898DeriveBytes(sifre, tuz, 100000, HashAlgorithmName.SHA256);
            return Convert.ToBase64String(kdf.GetBytes(32));
        }

        private void KayitOl()
        {
            string ad = txtKullanici.Text.Trim();
            if (string.IsNullOrEmpty(ad) || txtSifre.Text.Length < 4)
            {
                MessageBox.Show("Bir kullanıcı adı ve en az 4 karakterlik şifre yaz.");
                return;
            }

            try
            {
                using var conn = new MySqlConnection(Baglanti);
                using var cmd = new MySqlCommand(
                    "INSERT INTO users (kullanici_adi, sifre, rol) VALUES (@ad, @sifre, 'user')", conn);
                cmd.Parameters.AddWithValue("@ad", ad);
                cmd.Parameters.AddWithValue("@sifre", Sifrele(ad, txtSifre.Text));
                conn.Open();
                cmd.ExecuteNonQuery();

                MessageBox.Show("Kayıt tamam. Şimdi giriş yapabilirsin.");
            }
            catch (MySqlException ex) when (ex.Number == 1062)
            {
                MessageBox.Show("Bu kullanıcı adı alınmış, başka bir ad dene.");
            }
            catch (Exception ex)
            {
                MessageBox.Show("Kayıt olunamadı: " + ex.Message);
            }
        }

        private void GirisYap()
        {
            string ad = txtKullanici.Text.Trim();
            if (string.IsNullOrEmpty(ad) || string.IsNullOrEmpty(txtSifre.Text))
            {
                MessageBox.Show("Kullanıcı adı ve şifre yaz.");
                return;
            }

            try
            {
                using var conn = new MySqlConnection(Baglanti);
                using var cmd = new MySqlCommand(
                    "SELECT rol FROM users WHERE kullanici_adi = @ad AND sifre = @sifre LIMIT 1", conn);
                cmd.Parameters.AddWithValue("@ad", ad);
                cmd.Parameters.AddWithValue("@sifre", Sifrele(ad, txtSifre.Text));
                conn.Open();

                object rolObj = cmd.ExecuteScalar();
                if (rolObj != null)
                {
                    AktifKullanici = ad;
                    AktifRol = rolObj.ToString();
                    DialogResult = DialogResult.OK;
                    Close();
                    return;
                }

                MessageBox.Show("Kullanıcı adı veya şifre yanlış.");
            }
            catch (Exception ex)
            {
                MessageBox.Show("Giriş yapılamadı: " + ex.Message);
            }
        }
    }
}
