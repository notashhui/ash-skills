-- Read-only: prints the favorite songs in the Mac Music app's library.
-- One song per line: title <tab> artist <tab> album <tab> genre
-- Run: osascript apple-music-favorites.applescript
-- It changes nothing in Music and sends nothing over the network.
with timeout of 90 seconds
	tell application "Music"
		set favs to (tracks of library playlist 1 whose favorited is true)
		if (count of favs) is 0 then return "NO_FAVORITES"
		set out to {}
		repeat with t in favs
			set end of out to (name of t) & tab & (artist of t) & tab & (album of t) & tab & (genre of t)
		end repeat
	end tell
end timeout
set AppleScript's text item delimiters to linefeed
return out as text
