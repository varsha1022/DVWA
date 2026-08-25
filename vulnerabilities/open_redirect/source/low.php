<?php

if (array_key_exists ("redirect", $_GET) && $_GET['redirect'] != "") {
	header ("location: " . $_GET['redirect']);
	return;
}

http_response_code (500);
?>
<p>Missing redirect target.</p>
<?php
return;
?>
