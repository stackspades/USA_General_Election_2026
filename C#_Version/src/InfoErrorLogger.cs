namespace ElectionArchiver;
using NLog;
public static class InfoErrorLogger
{
    private static readonly Logger Logger = LogManager.GetCurrentClassLogger();
    public static void LogInfo(string message)
    {
        Logger.Info(message);
    }
    
    public static void LogError(string message)
    {
        Logger.Error(message);
    }
    
    public static void LogAndPrintInfo(string message)
    {
        Logger.Error(message);
        Console.WriteLine($"{DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.ffffff")}: {message}");
    }
    
    public static void LogAndPrintError(string message)
    {
        Logger.Error(message);
        Console.WriteLine($"{DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss.ffffff")}: {message}");
    }
}