// XOS default desktop: wallpaper, a slim top bar and a floating dock.
function trySet(obj, key, value) { try { obj[key] = value; } catch (e) { print("XOS layout: could not set " + key); } }

// Wallpaper on every desktop
var desks = desktopsForActivity(currentActivity());
for (var i = 0; i < desks.length; i++) {
    desks[i].wallpaperPlugin = "org.kde.image";
    desks[i].currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desks[i].writeConfig("Image", "file:///usr/share/wallpapers/XOS-Vibrant/");
}

// Top bar: XOS launcher, app menu, tray, clock
var top = new Panel;
top.location = "top";
top.height = Math.round(gridUnit * 1.6);
trySet(top, "floating", false);
var launcher = top.addWidget("org.kde.plasma.kickoff");
launcher.currentConfigGroup = ["General"];
launcher.writeConfig("icon", "/usr/share/pixmaps/xos-logo-color.svg");
top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.digitalclock");

// Floating dock: hides when a window touches it
var dock = new Panel;
dock.location = "bottom";
dock.height = Math.round(gridUnit * 3.4);
trySet(dock, "alignment", "center");
trySet(dock, "lengthMode", "fit");
trySet(dock, "hiding", "dodgewindows");
trySet(dock, "floating", true);
var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:org.kde.dolphin.desktop",
    "applications:org.mozilla.firefox.desktop",
    "applications:steam.desktop",
    "applications:org.blender.Blender.desktop",
    "applications:org.kde.konsole.desktop",
    "applications:systemsettings.desktop"
]);
dock.addWidget("org.kde.plasma.marginsseparator");
dock.addWidget("org.kde.plasma.trash");
