<?php

if (array_key_exists ("redirect", $_GET) && $_GET['redirect'] != "") {
	if (preg_match ("/http:\/\/|https:\/\//i", $_GET['redirect'])) {
		http_response_code (500);
		?>
		<p>Absolute URLs not allowed.</p>
		<?php
        return;
	} else {
		header ("location: " . $_GET['redirect']);
        return;
	}
}

http_response_code (500);
?>
<p>Missing redirect target.</p>
<?php
return;
?>
