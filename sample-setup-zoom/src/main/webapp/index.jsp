<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.time.LocalTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    String currentTime = LocalTime.now()
        .format(DateTimeFormatter.ofPattern("hh:mm:ss a"));
%>

<!DOCTYPE html>
<html>
<head>
    <title>Zoom Meeting</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #181818;
            color: white;
            height: 100vh;
            overflow: hidden;
        }

        /* Header */
        .header {
            height: 60px;
            background: #242424;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 25px;
        }

        .logo {
            font-size: 23px;
            font-weight: bold;
            color: #2D8CFF;
        }

        .meeting-info {
            color: #ccc;
            font-size: 13px;
        }

        /* Main Meeting Area */
        .meeting-container {
            display: flex;
            height: calc(100vh - 135px);
            padding: 15px;
            gap: 15px;
        }

        .video-section {
            flex: 1;
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            grid-template-rows: repeat(2, 1fr);
            gap: 12px;
        }

        .participant {
            background: #292929;
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
            overflow: hidden;
        }

        .avatar {
            width: 100px;
            height: 100px;
            background: #3b82f6;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 38px;
            font-weight: bold;
        }

        .participant:nth-child(2) .avatar {
            background: #8b5cf6;
        }

        .participant:nth-child(3) .avatar {
            background: #059669;
        }

        .participant:nth-child(4) .avatar {
            background: #d97706;
        }

        .participant-name {
            position: absolute;
            bottom: 12px;
            left: 15px;
            background: rgba(0,0,0,0.6);
            padding: 7px 12px;
            border-radius: 5px;
            font-size: 13px;
        }

        /* Side Panel */
        .side-panel {
            width: 280px;
            background: #242424;
            border-radius: 12px;
            padding: 18px;
        }

        .side-panel h3 {
            margin-bottom: 20px;
        }

        .side-panel p {
            padding: 12px 0;
            border-bottom: 1px solid #444;
            color: #ddd;
        }

        /* Bottom Toolbar */
        .toolbar {
            height: 75px;
            background: #242424;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 25px;
        }

        .control {
            border: none;
            background: #393939;
            color: white;
            padding: 12px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
        }

        .control:hover {
            background: #555;
        }

        .active {
            background: #d93025;
        }

        .leave {
            background: #d93025;
        }

        .leave:hover {
            background: #b71c1c;
        }

        @media(max-width: 750px) {
            .meeting-container {
                flex-direction: column;
                overflow-y: auto;
            }

            .video-section {
                grid-template-columns: 1fr;
                grid-template-rows: repeat(4, 180px);
            }

            .side-panel {
                width: 100%;
            }

            .toolbar {
                gap: 5px;
                flex-wrap: wrap;
            }

            .control {
                padding: 10px;
                font-size: 11px;
            }
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header class="header">
        <div class="logo">Zoom</div>

        <div class="meeting-info">
            Meeting ID: 847 291 5630 |
            <%= currentTime %>
        </div>
    </header>

    <!-- Meeting Container -->
    <main class="meeting-container">

        <!-- Participant Videos -->
        <section class="video-section">

            <div class="participant">
                <div class="avatar">A</div>
                <div class="participant-name">Aaditya (You)</div>
            </div>

            <div class="participant">
                <div class="avatar">R</div>
                <div class="participant-name">Rahul</div>
            </div>

            <div class="participant">
                <div class="avatar">S</div>
                <div class="participant-name">Sneha</div>
            </div>

            <div class="participant">
                <div class="avatar">V</div>
                <div class="participant-name">Vikash</div>
            </div>

        </section>

        <!-- Participants Panel -->
        <aside class="side-panel" id="sidePanel">

            <h3>Participants (4)</h3>

            <p>🎤 Aaditya (Host)</p>
            <p>🎤 Rahul</p>
            <p>🎤 Sneha</p>
            <p>🎤 Vikash</p>

        </aside>

    </main>

    <!-- Bottom Toolbar -->
    <footer class="toolbar">

        <button class="control" id="micBtn"
                onclick="toggleMic()">
            🎤 Mute
        </button>

        <button class="control" id="cameraBtn"
                onclick="toggleCamera()">
            📹 Stop Video
        </button>

        <button class="control"
                onclick="toggleScreenShare()">
            🖥 Share Screen
        </button>

        <button class="control"
                onclick="toggleParticipants()">
            👥 Participants
        </button>

        <button class="control"
                onclick="toggleChat()">
            💬 Chat
        </button>

        <button class="control leave"
                onclick="leaveMeeting()">
            Leave Meeting
        </button>

    </footer>

    <script>

        let micOn = true;
        let cameraOn = true;

        function toggleMic() {
            micOn = !micOn;

            let btn = document.getElementById("micBtn");

            btn.innerHTML = micOn ? "🎤 Mute" : "🔇 Unmute";
            btn.classList.toggle("active", !micOn);
        }

        function toggleCamera() {
            cameraOn = !cameraOn;

            let btn = document.getElementById("cameraBtn");

            btn.innerHTML = cameraOn
                ? "📹 Stop Video"
                : "📷 Start Video";

            btn.classList.toggle("active", !cameraOn);
        }

        function toggleScreenShare() {
            alert("Screen sharing UI activated!");
        }

        function toggleParticipants() {
            let panel = document.getElementById("sidePanel");

            panel.style.display =
                panel.style.display === "none" ? "block" : "none";
        }

        function toggleChat() {
            alert("Chat panel opened!");
        }

        function leaveMeeting() {
            if (confirm("Are you sure you want to leave this meeting?")) {
                alert("You have left the meeting.");
                window.location.href = "index.jsp";
            }
        }

    </script>

</body>
</html>