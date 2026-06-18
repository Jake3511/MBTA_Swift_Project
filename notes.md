Summary:
The goal of this assignment is to create a simple app that checks when a subway line has alerts that could affect travel

Phase 1: 
Design the UI using swiftUI library and assets.
`   • Create a header that includes different routes based off subway name(red line, green line, blue line, orange line)
    • Clicking on one of thes options reveals if their is any delay or alerts associated with the stops
    • Information should be displayed as text boxes that expand when clicking the arrow(only expand when their is an alert)
    

Phase 2:
Design the backend and make network calls in Swift
    • Generate API key
    • Make a request to the public api(include api key in bearer schema) and retrieve description, date/time, and line
    • We only want to return two things to the user.  The header, which acts as a title that displays the current event/alert to the user, and the description, which displays the current reason for why
    
Phase 3: (If I spent more time on this)
Introduce unit, integration, and E2E testing to codebase
