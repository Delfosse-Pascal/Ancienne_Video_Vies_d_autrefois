@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set OUTPUT=index.html

rem === Création du fichier HTML complet ===
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo ^<meta charset="UTF-8"^>
echo ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo ^<title^>Structure du site – Index principaux^</title^>

rem === Liens externes et icônes ===
echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo ^<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"^>

rem === Styles internes ===
echo ^<style^>
echo body {
echo   font-family: "Book Antiqua", "Georgia", serif;
echo   background: radial-gradient^(circle at top left, #faf6ef, #e9decf^);
echo   color: #2c1e0f;
echo   margin: 0;
echo   padding: 40px;
echo   animation: fadeIn 2s ease-in;
echo }
echo h1 {
echo   text-align: center;
echo   color: #4b3621;
echo   font-size: 2em;
echo   text-shadow: 1px 1px 3px rgba^(0,0,0,0.3^);
echo   animation: float 5s ease-in-out infinite;
echo }
echo ul {
echo   list-style: none;
echo   margin: 2em auto;
echo   padding-left: 0;
echo   max-width: 900px;
echo }
echo li {
echo   margin: .5em 0;
echo   background: linear-gradient^(90deg, #fffdf8, #f7e9cf^);
echo   padding: .6em 1em;
echo   border-radius: 12px;
echo   box-shadow: 0 2px 5px rgba^(0,0,0,0.1^);
echo   transition: all .4s ease;
echo   display: flex;
echo   align-items: center;
echo }
echo li:hover {
echo   transform: translateX^(10px^) scale^(1.03^);
echo   background: linear-gradient^(90deg, #ffeec0, #fff6d6^);
echo   box-shadow: 0 4px 12px rgba^(0,0,0,0.2^);
echo }
echo li::before {
echo   content: "🌐";
echo   margin-right: 0.8em;
echo   font-size: 1.3em;
echo   animation: glow 3s infinite;
echo }
echo a {
echo   text-decoration: none;
echo   color: #3b2b14;
echo   font-weight: bold;
echo   flex: 1;
echo   transition: color .3s ease;
echo }
echo a:hover {
echo   color: #7b4f16;
echo   text-shadow: 0 0 5px rgba^(255,215,0,0.6^);
echo }
echo .social-section {
echo   text-align: center;
echo   margin: 3em auto 2em;
echo   max-width: 900px;
echo }
echo .social-section h2 {
echo   color: #4b3621;
echo   font-size: 1.5em;
echo   margin-bottom: 1.5em;
echo   text-shadow: 1px 1px 2px rgba^(0,0,0,0.2^);
echo }
echo .social-buttons {
echo   display: flex;
echo   flex-wrap: wrap;
echo   gap: 15px;
echo   justify-content: center;
echo   padding: 0;
echo   list-style: none;
echo }
echo .social-btn {
echo   display: inline-flex;
echo   align-items: center;
echo   gap: 10px;
echo   padding: 12px 24px;
echo   text-decoration: none;
echo   color: white;
echo   border-radius: 50px;
echo   font-weight: 600;
echo   font-size: 16px;
echo   transition: all 0.3s ease;
echo   box-shadow: 0 4px 15px rgba^(0, 0, 0, 0.2^);
echo }
echo .social-btn:hover {
echo   transform: translateY^(-3px^);
echo   box-shadow: 0 6px 20px rgba^(0, 0, 0, 0.3^);
echo   color: white;
echo   text-shadow: none;
echo }
echo .social-btn i {
echo   font-size: 20px;
echo }
echo .pinterest {
echo   background: linear-gradient^(135deg, #E60023, #bd081c^);
echo }
echo .flickr {
echo   background: linear-gradient^(135deg, #0063DC, #0046a3^);
echo }
echo .tumblr {
echo   background: linear-gradient^(135deg, #35465C, #1d2935^);
echo }
echo .x-twitter {
echo   background: linear-gradient^(135deg, #000000, #333333^);
echo }
echo .tiktok {
echo   background: linear-gradient^(135deg, #000000, #ee1d52^);
echo }
echo .youtube {
echo   background: linear-gradient^(135deg, #FF0000, #cc0000^);
echo }
echo footer {
echo   text-align: center;
echo   margin-top: 3em;
echo   color: #555;
echo   font-size: .9em;
echo   animation: fadeIn 3s ease-in;
echo }
echo @keyframes fadeIn {from {opacity:0;} to {opacity:1;}}
echo @keyframes float {0%%%% {transform: translateY^(0^);} 50%%%% {transform: translateY^(-10px^);} 100%%%% {transform: translateY^(0^);}}
echo @keyframes glow {
echo   0%%%% {filter: drop-shadow^(0 0 0px rgba^(255,215,0,0^)^);}
echo   50%%%% {filter: drop-shadow^(0 0 6px rgba^(255,215,0,0.9^)^);}
echo   100%%%% {filter: drop-shadow^(0 0 0px rgba^(255,215,0,0^)^);}
echo }
echo @media ^(max-width: 600px^) {
echo   .social-btn {
echo     font-size: 14px;
echo     padding: 10px 20px;
echo   }
echo }
echo ^</style^>
echo ^</head^>
echo ^<body^>

echo ^<h1^>Index principaux du site^</h1^>
echo ^<ul^>
) > "%OUTPUT%"

rem === Ajout des index de premier niveau ===
for /d %%D in (*) do (
    if exist "%%D\index.html" (
        echo ^<li^>^<a href="%%D/index.html" target="_blank"^>%%D/index.html^</a^>^</li^> >> "%OUTPUT%"
    )
)

rem === Ajoute un lien pour l'index racine ===
if exist "index.html" (
    echo ^<li^>^<a href="index.html" target="_blank"^>Racine / index.html^</a^>^</li^> >> "%OUTPUT%"
)

rem === Section Réseaux Sociaux ===
(
echo ^</ul^>
echo.
echo ^<div class="social-section"^>
echo   ^<h2^>Suivez-moi sur les réseaux sociaux^</h2^>
echo   ^<div class="social-buttons"^>
echo     ^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank" class="social-btn pinterest"^>
echo       ^<i class="fab fa-pinterest"^>^</i^>
echo       ^<span^>Pinterest^</span^>
echo     ^</a^>
echo     ^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank" class="social-btn flickr"^>
echo       ^<i class="fab fa-flickr"^>^</i^>
echo       ^<span^>Flickr^</span^>
echo     ^</a^>
echo     ^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank" class="social-btn tumblr"^>
echo       ^<i class="fab fa-tumblr"^>^</i^>
echo       ^<span^>Tumblr^</span^>
echo     ^</a^>
echo     ^<a href="https://x.com/PascalDelfossee" target="_blank" class="social-btn x-twitter"^>
echo       ^<i class="fab fa-x-twitter"^>^</i^>
echo       ^<span^>X^</span^>
echo     ^</a^>
echo     ^<a href="https://www.tiktok.com/@delfossepascal" target="_blank" class="social-btn tiktok"^>
echo       ^<i class="fab fa-tiktok"^>^</i^>
echo       ^<span^>TikTok^</span^>
echo     ^</a^>
echo     ^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank" class="social-btn youtube"^>
echo       ^<i class="fab fa-youtube"^>^</i^>
echo       ^<span^>YouTube^</span^>
echo     ^</a^>
echo   ^</div^>
echo ^</div^>
echo.
echo ^<footer^>Créé avec élégance par ^<b^>structure.bat^</b^> — %date% à %time%^</footer^>
echo ^</body^>
echo ^</html^>
) >> "%OUTPUT%"

echo.
echo ✅ Ton index est né, complet, avec boutons sociaux modernes et animations élégantes.
echo.
pause