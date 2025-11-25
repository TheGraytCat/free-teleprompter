# Free Teleprompter - Raw Idea

## Feature Description

### Free Teleprompter spec
- Name: Free Teleprompter
- OS: iOS only
- Development framework: Native iOS
- UI: Use standard UI components provided by iOS
- Entities:
    - Scripts
        - Name
        - Body
- Screens
    - Home
        - List of scripts
        - If no scripts, a placeholder and a button to create a script
    - View script: script in a scrollable view in big letters, you should be able to start recording or delete a script with confirmation
        - When hit delete, confirm with a modal
    - Edit script: You should be able to create a script and edit a script - a scrollable and editable view with big letters, save and cancel buttons
    - Recording: when you click on Record, you turn on the camera and microphone
        - From camera is selected by default, but you can change it
        - There is a record button that is changed by a stop button once you start recording
        - Settings: scrolling speed. Keep it in memory. Use a reasonable default. Once you leave the screen, the setting is gone, so you have to reset it each time
        - Once a record is clicked, the overlay starts to scroll down, with the scrolling speed set by the scrolling speed setting. You can adjust the scrolling position with your finger, and it will keep scrolling from the place where you left it
        - Once you click "Stop", you get presented with the "Done" button
        - The Done button triggers a new overlay that allows deleting or sharing the video with other apps/devices via AirDrop. The standard share widget that now also offers saving the video to FS
- Storage: Use the built-in SQL storage of iOS. No iCloud sync.
- Permissions:
    - Camera
    - Microphone
    - Share videos with other apps
- Testing: no automatic tests at all, everything will be tested manually on a physical device or a simulator
