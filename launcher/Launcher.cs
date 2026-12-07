// Mosaik Studio – Windows-Starter
// Enthält die komplette App (app/Mosaik Studio.html) als eingebettete Ressource,
// legt sie im Benutzerordner ab und öffnet sie in Microsoft Edge (oder Chrome) als eigenes App-Fenster.
// Es wird nichts installiert und nichts aus dem Internet geladen.
using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Windows.Forms;
using Microsoft.Win32;

[assembly: AssemblyTitle("Mosaik Studio")]
[assembly: AssemblyProduct("Mosaik Studio")]
[assembly: AssemblyDescription("Fotobuch-Seiten lückenlos aus deinen Fotos setzen")]
[assembly: AssemblyCompany("Tobimachtdas")]
[assembly: AssemblyCopyright("Tobimachtdas – youtube.com/@tobimachtdas")]
[assembly: AssemblyVersion("1.0.0.0")]
[assembly: AssemblyFileVersion("1.0.0.0")]

static class Program
{
    [STAThread]
    static int Main(string[] args)
    {
        try
        {
            string dir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Tobimachtdas", "MosaikStudio");
            Directory.CreateDirectory(dir);
            string html = Path.Combine(dir, "MosaikStudio.html");

            byte[] data;
            using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream("MosaikStudio.html"))
            using (MemoryStream ms = new MemoryStream())
            {
                s.CopyTo(ms);
                data = ms.ToArray();
            }
            if (!File.Exists(html) || !SameBytes(File.ReadAllBytes(html), data)) File.WriteAllBytes(html, data);

            string url = new Uri(html).AbsoluteUri;
            string browser = FindBrowser();

            if (args.Length > 0 && args[0] == "--selftest")
            {
                File.WriteAllText(Path.Combine(dir, "selftest.txt"),
                    "html=" + html + "\r\nurl=" + url + "\r\nbrowser=" + (browser ?? "(keiner, Standardbrowser)") + "\r\nbytes=" + data.Length + "\r\n");
                return 0;
            }

            if (browser != null)
            {
                ProcessStartInfo psi = new ProcessStartInfo(browser, "--app=\"" + url + "\" --start-maximized");
                psi.UseShellExecute = false;
                Process.Start(psi);
            }
            else
            {
                Process.Start(html);
            }
            return 0;
        }
        catch (Exception ex)
        {
            MessageBox.Show("Mosaik Studio konnte nicht gestartet werden.\n\n" + ex.Message, "Mosaik Studio", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 1;
        }
    }

    static bool SameBytes(byte[] a, byte[] b)
    {
        if (a.Length != b.Length) return false;
        for (int i = 0; i < a.Length; i++) if (a[i] != b[i]) return false;
        return true;
    }

    static string FindBrowser()
    {
        foreach (string exe in new[] { "msedge.exe", "chrome.exe" })
        {
            foreach (RegistryKey root in new[] { Registry.CurrentUser, Registry.LocalMachine })
            {
                using (RegistryKey key = root.OpenSubKey(@"SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\" + exe))
                {
                    string p = key == null ? null : key.GetValue("") as string;
                    if (!string.IsNullOrEmpty(p) && File.Exists(p.Trim('"'))) return p.Trim('"');
                }
            }
            string[] bases = {
                Environment.GetEnvironmentVariable("ProgramFiles(x86)"),
                Environment.GetEnvironmentVariable("ProgramFiles"),
                Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData)
            };
            string sub = exe == "msedge.exe" ? @"Microsoft\Edge\Application\msedge.exe" : @"Google\Chrome\Application\chrome.exe";
            foreach (string b in bases)
            {
                if (string.IsNullOrEmpty(b)) continue;
                string p = Path.Combine(b, sub);
                if (File.Exists(p)) return p;
            }
        }
        return null;
    }
}
