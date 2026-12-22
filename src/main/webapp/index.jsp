
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<%
String search = request.getParameter("search");
String selected = request.getParameter("video");

String[][] cartoons = {
    {"Tom and Jerry", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Ben 10", "Action", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Powerpuff Girls", "Adventure", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Scooby Doo", "Mystery", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Dexter's Laboratory", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Courage the Cowardly Dog", "Adventure", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Teen Titans", "Action", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Adventure Time", "Adventure", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"The Amazing World of Gumball", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Regular Show", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Looney Tunes", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"},
    {"Motu Patlu", "Comedy", "https://www.youtube.com/embed/5Vj7Y3g7Y0A"}
};

String[][] colors = {
    {"#ff5722","#ff9800"},
    {"#009688","#00bcd4"},
    {"#e91e63","#9c27b0"},
    {"#673ab7","#3f51b5"},
    {"#2196f3","#00bcd4"},
    {"#795548","#ff9800"},
    {"#3f51b5","#9c27b0"},
    {"#009688","#4caf50"},
    {"#ff9800","#ff5722"},
    {"#607d8b","#3f51b5"},
    {"#e91e63","#ff5722"},
    {"#4caf50","#009688"}
};

int count = 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Cartoon World - Watch Cartoons Online</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #101014;
    color: white;
    font-family: Arial, sans-serif;
}

header {
    height: 75px;
    background: #080808;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 5%;
    position: sticky;
    top: 0;
    z-index: 100;
}

.logo {
    font-size: 28px;
    font-weight: bold;
    color: #ffcc00;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 22px;
}

nav a:hover {
    color: #ffcc00;
}

.search {
    display: flex;
    gap: 5px;
}

.search input {
    padding: 10px;
    border: none;
    border-radius: 5px;
    width: 180px;
}

.search button {
    background: #ffcc00;
    border: none;
    padding: 10px 15px;
    border-radius: 5px;
    cursor: pointer;
}

.hero {
    min-height: 360px;
    padding: 80px 7%;
    background: linear-gradient(110deg,#6200ea,#e91e63,#ff9800);
}

.hero h1 {
    font-size: 48px;
    margin-bottom: 15px;
}

.hero p {
    font-size: 19px;
    margin-bottom: 25px;
}

.watch-btn {
    display: inline-block;
    background: #ffcc00;
    color: black;
    padding: 13px 25px;
    border-radius: 5px;
    text-decoration: none;
    font-weight: bold;
}

.container {
    padding: 35px 5%;
}

.section-title {
    font-size: 25px;
    margin-bottom: 25px;
}

.categories {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-bottom: 30px;
}

.categories a {
    padding: 11px 22px;
    background: #25252c;
    color: white;
    border-radius: 20px;
    text-decoration: none;
}

.categories a:hover {
    background: #ffcc00;
    color: black;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fill,minmax(190px,1fr));
    gap: 22px;
}

.card {
    background: #202027;
    border-radius: 10px;
    overflow: hidden;
    transition: .3s;
}

.card:hover {
    transform: translateY(-7px);
    box-shadow: 0 5px 20px #000;
}

.thumbnail {
    height: 145px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 65px;
}

.card-content {
    padding: 15px;
}

.card h3 {
    margin-bottom: 8px;
}

.card p {
    color: #aaa;
    font-size: 13px;
}

.card a {
    display: block;
    margin-top: 14px;
    padding: 10px;
    text-align: center;
    background: #ffcc00;
    color: black;
    border-radius: 5px;
    text-decoration: none;
    font-weight: bold;
}

.player {
    background: #202027;
    padding: 20px;
    border-radius: 10px;
    margin-bottom: 35px;
}

.player iframe {
    width: 100%;
    height: 430px;
    border: none;
    border-radius: 8px;
}

footer {
    padding: 30px;
    background: #080808;
    text-align: center;
    color: #aaa;
}

@media(max-width:700px) {
    header {
        height: auto;
        padding: 15px;
        flex-wrap: wrap;
        gap: 15px;
    }

    nav {
        width: 100%;
    }

    nav a {
        margin: 0 10px 0 0;
    }

    .search input {
        width: 140px;
    }

    .hero h1 {
        font-size: 34px;
    }

    .player iframe {
        height: 250px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">🎬 CARTOON WORLD</div>

    <nav>
        <a href="index.jsp">Home</a>
        <a href="#categories">Categories</a>
        <a href="#movies">Cartoons</a>
        <a href="#about">About</a>
    </nav>

    <form class="search" method="get" action="index.jsp">
        <input type="text" name="search"
        placeholder="Search cartoons..."
        value="<%= search == null ? "" : search.replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;").replace(">","&gt;") %>">
        <button type="submit">Search</button>
    </form>
</header>

<section class="hero">
    <h1>Welcome to Cartoon World!</h1>
    <p>Your favourite cartoon entertainment destination.</p>
    <a href="#movies" class="watch-btn">Explore Cartoons ▶</a>
</section>

<div class="container" id="categories">

    <h2 class="section-title">Explore Categories</h2>

    <div class="categories">
        <a href="#movies">All Cartoons</a>
        <a href="index.jsp?search=Comedy#movies">Comedy</a>
        <a href="index.jsp?search=Action#movies">Action</a>
        <a href="index.jsp?search=Adventure#movies">Adventure</a>
        <a href="index.jsp?search=Mystery#movies">Mystery</a>
    </div>

    <% if(selected != null) { %>
    <div class="player">
        <h2>Now Playing</h2>
        <p style="margin:15px 0;">Selected cartoon: <%= selected.replace("<","&lt;").replace(">","&gt;") %></p>
        <iframe
            src="https://www.youtube-nocookie.com/embed/aqz-KE-bpKQ"
            title="Cartoon video player"
            allowfullscreen>
        </iframe>
        <p style="color:#aaa;margin-top:10px">
            Demo player. Replace the video ID with a video you own or have permission to embed.
        </p>
    </div>
    <% } %>

    <h2 class="section-title" id="movies">Popular Cartoons</h2>

    <div class="grid">

    <%
    for(int i=0; i<cartoons.length; i++) {

        boolean show = true;

        if(search != null && !search.trim().isEmpty()) {
            show = cartoons[i][0].toLowerCase().contains(search.toLowerCase())
                || cartoons[i][1].toLowerCase().contains(search.toLowerCase());
        }

        if(show) {
            count++;
    %>

        <div class="card">

            <div class="thumbnail"
                 style="background:linear-gradient(135deg,<%=colors[i][0]%>,<%=colors[i][1]%>)">
                🎨
            </div>

            <div class="card-content">
                <h3><%=cartoons[i][0]%></h3>

                <p>Category: <%=cartoons[i][1]%></p>

                <a href="index.jsp?video=<%=java.net.URLEncoder.encode(cartoons[i][0],"UTF-8")%>">
                    ▶ Watch Now
                </a>
            </div>

        </div>

    <%
        }
    }

    if(count == 0) {
    %>
        <p>No cartoons found. Try another search.</p>
    <%
    }
    %>

    </div>
</div>

<section class="container" id="about">
    <h2 class="section-title">About Cartoon World</h2>
    <p style="color:#aaa;line-height:1.8">
        Cartoon World is a cartoon entertainment web application.
        Browse cartoon categories, search your favourite shows
        and watch videos through authorized video sources.
    </p>
</section>

<footer>
    <p>© 2026 Cartoon World | JSP Cartoon Streaming Demo</p>
    <p style="margin-top:10px">Made with Java JSP, HTML and CSS</p>
</footer>

</body>
</html>
