<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Eclat | Prestige in Every Event</title>
<link rel="stylesheet" type="text/css" href="Style/homepage.css">
</head>
<body>
		<nav class="header_part">
			<h1 class="logo_name">Eclat</h1>
			<img/>
			<form action="signup.jsp" method="post">
			<input placeholder="let's start" class="login_btn" type="submit" value="Let's start"/>
			</form>
			</nav>
		<div class="middle_part">
			    <h1 class="tag_line">Eclat: Craft Unforgettable Elegance</h1>
			    <div class="carousel-container">
			        <div class="carousel">
			            <div class="event_type"><img src="Image/DiwaliEvent.png"/><h1 class="event_name">Diwali</h1></div>
			            <div class="event_type"><img src="Image/BirthdayEvent.png"/><h1 class="event_name">Birthday</h1></div>
			            <div class="event_type"><img src="Image/WeddingEvent.png"/><h1 class="event_name">Wedding</h1></div>
			            <div class="event_type"><img src="Image/FuneralEvent.png"/><h1 class="event_name">Funeral</h1></div>
			        </div>
			    </div>
			</div>
		<footer class="footer_part">
			<div class="left_footer">
				<table>
				<thead>
					<tr>
					<th class="head_point">About Us</th>
					<th class="head_point">Services</th>
					</tr>
					
				</thead>
				<tbody>
					<tr>
						<td class="bluet_point">Our Company</td>
						<td class="bluet_point">Features</td>	
					</tr>
					<tr>
						<td class="bluet_point">Our Work</td>
						<td class="bluet_point">FAQ</td>
					</tr>
					<tr><td class="bluet_point">Our Team</td></tr>
				</tbody>
				</table>
			</div>
			<div class="right_footer">
			<h1><b class="footer_contact">Contact Us : </b>+91 8824814130</h1>
			<h1><b class="footer_contact">Follow Us : </b>
			<img src="Image/facebook.png" class="logo"/>
			<img src="Image/instagram.png" class="logo"/>
			<img src="Image/whatsapp.png" class="logo"/>
			<img src="Image/linkedin.png" class="logo"/>
			</h1>
			</div>
		</footer>
		
		<script>
        document.addEventListener('DOMContentLoaded', function() {
            const carousel = document.querySelector('.carousel');
            const eventTypes = document.querySelectorAll('.event_type');
            let currentIndex = 0;

            function showImage(index) {
                eventTypes.forEach((event, i) => {
                    event.classList.remove('active');
                    if (i === index) {
                        event.classList.add('active');
                    }
                });
            }

            function nextImage() {
                currentIndex = (currentIndex + 1) % eventTypes.length;
                showImage(currentIndex);
            }

            // Start the loop with 5-second intervals
            showImage(currentIndex);
            setInterval(nextImage, 5000); // 5000ms = 5 seconds
        });
    </script>
</body>
</html>