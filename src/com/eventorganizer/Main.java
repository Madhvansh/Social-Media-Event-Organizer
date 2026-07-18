package com.eventorganizer;

import com.eventorganizer.store.DataStore;
import com.eventorganizer.store.Persistence;
import com.eventorganizer.ui.App;
import com.eventorganizer.ui.theme.FontLoader;
import com.eventorganizer.ui.theme.Theme;
import com.eventorganizer.utils.LogConfig;
import com.eventorganizer.utils.Preferences;
import com.eventorganizer.utils.ShutdownHook;

import javax.swing.UIManager;

public class Main {
    public static void main(String[] args) {
        if (handleCommandLine(args)) {
            return;
        }

        LogConfig.init();
        ShutdownHook.install();

        // Load reduced-motion + other UI prefs before the rest of the UI initialises.
        Preferences.load();

        // load fonts before setting up the theme
        FontLoader.load();

        try {
            Class<?> flat = Class.forName("com.formdev.flatlaf.FlatDarkLaf");
            flat.getMethod("setup").invoke(null);
        } catch (ReflectiveOperationException e) {
            try { UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName()); }
            catch (Exception ignored) { }
        }

        Theme.applyToUIManager();

        // load saved data if it exists, or create some sample accounts
        boolean restored = Persistence.load();
        if (!restored) {
            DataStore.INSTANCE.seed();
        }

        new App().start();
    }

    private static boolean handleCommandLine(String[] args) {
        if (args.length == 0) {
            return false;
        }

        if ("--version".equals(args[0])) {
            Package appPackage = Main.class.getPackage();
            String version = appPackage == null ? null : appPackage.getImplementationVersion();
            System.out.println("Social Media Event Organizer "
                    + (version == null ? "development" : version));
            return true;
        }

        if ("--help".equals(args[0]) || "-h".equals(args[0])) {
            System.out.println("Usage: java -jar social-media-event-organizer.jar [--help | --version]");
            System.out.println("Run without arguments to open the desktop application.");
            return true;
        }

        return false;
    }
}
