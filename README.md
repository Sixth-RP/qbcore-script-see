# QBCore Script Viewer

A FiveM resource for QBCore framework that allows administrators to view, manage, and control all ensured scripts on the server with a beautiful UI.

## Features

- 📋 **View All Resources**: See all ensured scripts on your server in a clean, organized interface
- 🎯 **Real-time Status**: Monitor which scripts are running, stopped, or in other states
- 🔄 **Resource Control**: Start, stop, and restart resources directly from the UI
- 🔍 **Search Functionality**: Quickly find specific scripts using the search bar
- 📊 **Statistics Dashboard**: View total, running, and stopped script counts at a glance
- 🔐 **Permission System**: ACE permission-based access control
- ⚡ **Auto-refresh**: Configurable auto-refresh interval for live updates
- 🎨 **Modern UI**: Beautiful gradient design with smooth animations

## Installation

1. Download and extract the resource to your `resources` folder
2. Add `ensure qb-scriptview` to your `server.cfg`
3. Configure permissions in `config.lua`
4. Restart your server

## Commands

- `/scriptview` - Toggle the script viewer UI
- `/scripts` - Alternative command to toggle the UI

## Configuration

Edit `config.lua` to customize the resource:

```lua
Config = {}

-- Permission settings
Config.UseAcePermissions = true -- Set to false to allow all players
Config.AcePermission = 'command.scriptview' -- Ace permission required

-- UI Settings
Config.DefaultOpen = false -- Whether the UI opens by default
Config.RefreshInterval = 5000 -- Auto-refresh interval in milliseconds (0 to disable)

-- Display Settings
Config.ShowResourceStatus = true -- Show if resource is started/stopped
Config.ShowResourceAuthor = true -- Show resource author if available
Config.ShowResourceVersion = true -- Show resource version if available
```

## Permissions

To give a player access to the script viewer, add the following to your `server.cfg`:

```
add_ace group.admin command.scriptview allow
```

Or for a specific player:

```
add_ace identifier.license:YOUR_LICENSE command.scriptview allow
```

## Requirements

- QBCore Framework
- Basic understanding of FiveM resource management

## Usage

1. Use `/scriptview` or `/scripts` command in-game
2. Browse through all server resources
3. Use the search bar to find specific scripts
4. Click action buttons to:
   - **Restart**: Restart a running resource
   - **Stop**: Stop a running resource
   - **Start**: Start a stopped resource
5. Click the refresh button to manually update the list
6. Press ESC or click the X button to close

## Features Breakdown

### Resource Information Display
- Resource name
- Current state (started/stopped/other)
- Description
- Author
- Version

### Action Buttons
- **Restart**: Restarts the selected resource
- **Stop**: Stops a running resource
- **Start**: Starts a stopped resource

### Statistics
- Total Scripts: Shows the total number of resources
- Running: Shows how many scripts are currently running
- Stopped: Shows how many scripts are stopped

## Screenshots

The UI features a modern purple gradient theme with:
- Responsive design
- Smooth animations
- Color-coded status badges
- Easy-to-use action buttons
- Real-time search filtering

## Support

For issues or suggestions, please open an issue on the GitHub repository.

## License

This project is licensed under the terms specified in the LICENSE file.

## Credits

Created by Sixth-RP for the QBCore community
my fivem mods
