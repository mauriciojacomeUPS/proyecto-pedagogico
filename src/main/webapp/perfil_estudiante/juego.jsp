<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // VALIDACIÓN DE SESIÓN
    String nombre = (String) session.getAttribute("usuario_nombre");
    if (nombre == null) { response.sendRedirect("../login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡Desafío Botánico! | El Bosque Mágico</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Fredoka+One&family=Nunito:wght@600;800&display=swap" rel="stylesheet">
    <link href="../css/estilos.css" rel="stylesheet" type="text/css" />
    
    <style>
        html, body { height: 100%; display: flex; flex-direction: column; margin: 0; }
        .content-wrapper { flex: 1 0 auto; display: flex; flex-direction: column; align-items: center; padding-bottom: 50px; }
        
        body { 
            background: linear-gradient(135deg, #ECFDF5 0%, #D1FAE5 100%); 
            font-family: 'Nunito', sans-serif; 
            color: #064E3B; 
        }

        .titulo-juego { 
            font-family: 'Fredoka One', cursive;
            color: #991B1B; 
            text-shadow: 2px 2px #FFFFFF; 
            font-size: 3.5rem; 
            margin-top: 40px; 
        }

        .quiz-card {
            background: #FFFFFF; 
            border-radius: 30px; 
            border: 5px solid #D97706; 
            padding: 40px; 
            box-shadow: 0 15px 35px rgba(6, 78, 59, 0.15);
            max-width: 800px; 
            width: 100%;
            position: relative;
        }

        .score-badge {
            position: absolute;
            top: -20px;
            right: 30px;
            background-color: #15803D; 
            color: #FFFFFF; 
            padding: 10px 25px;
            border-radius: 50px;
            font-size: 1.5rem;
            border: 4px solid #FFFFFF;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .question-text { 
            color: #14532D; 
            font-size: 2.2rem; 
            line-height: 1.3; 
            font-family: 'Fredoka One', cursive;
        }

        .kahoot-btn-3d {
            color: #FFFFFF;
            font-size: 1.4rem;
            font-weight: bold;
            border: none;
            padding: 20px 15px;
            border-radius: 15px;
            transition: all 0.1s ease;
            box-shadow: 0 8px 0 rgba(0,0,0,0.2);
            text-shadow: 1px 1px 2px rgba(0,0,0,0.3);
            width: 100%;
            cursor: pointer;
        }
        
        .btn-red { background-color: #B91C1C; box-shadow: 0 8px 0 #7F1D1D; }
        .btn-blue { background-color: #1D4ED8; box-shadow: 0 8px 0 #1E3A8A; }
        .btn-yellow { background-color: #B45309; box-shadow: 0 8px 0 #78350F; } 
        .btn-green { background-color: #15803D; box-shadow: 0 8px 0 #14532D; }

        .kahoot-btn-3d:hover { filter: brightness(1.1); transform: translateY(-3px); }
        .kahoot-btn-3d:active { transform: translateY(5px); box-shadow: 0 3px 0 rgba(0,0,0,0.2); }

        .btn-salir {
            border: 3px solid #991B1B;
            color: #991B1B;
            transition: all 0.2s;
        }
        .btn-salir:hover { background-color: #991B1B; color: #FFFFFF; }

        .main-footer { flex-shrink: 0; background-color: #064E3B; color: #FFFFFF; padding: 20px 0; border-top: 5px solid #047857; }
    </style>
</head>
<body>

<header class="text-center w-100 pt-2">
    <h1 class="titulo-juego"><i class="bi bi-controller" aria-hidden="true"></i> ¡Desafío Curioso!</h1>
</header>

<main class="content-wrapper w-100 px-3">
    <div class="container text-center">
        <p class="fs-4 fw-bold text-dark mb-5">Demuestra lo que aprendiste explorando las plantas.</p>
        
        <div id="game-container" class="quiz-card mx-auto text-center">
            
            <div id="score-display" class="score-badge fw-bold" aria-live="polite">
                <span aria-hidden="true">⭐</span> 0 Pts
            </div>

            <div aria-live="assertive">
                <h2 id="question" class="question-text mb-4 mt-3">Preparando desafío...</h2>
            </div>
            
            <div id="options" class="row g-3 mt-2 justify-content-center" role="group" aria-label="Opciones de respuesta">
                </div>
            
            <div id="feedback" class="mt-4 fw-bold" style="font-size: 2rem; min-height: 48px;" role="alert" aria-live="assertive"></div>
            
        </div>

        <a href="aventura.jsp" class="btn btn-salir rounded-pill px-5 py-3 fs-5 fw-bold bg-white mt-5">
            <i class="bi bi-x-circle-fill me-2" aria-hidden="true"></i> Salir del Desafío
        </a>
    </div>
</main>

<footer class="main-footer text-center">
    <div class="container">
        <span class="fw-bold"><i class="bi bi-tree-fill text-success" aria-hidden="true"></i> Aventura Botánica &copy; 2026</span>
    </div>
</footer>

<jsp:include page="../accesibilidad.jsp" />

<script>
    // Banco completo de preguntas basadas en los datos curiosos
    const questionPool = [
        { q: "¿Por qué las manzanas flotan en el agua?", correct: "Tienen un 25% de aire", incorrect: ["Tienen poco peso", "Tienen magia natural", "No absorben líquidos"] },
        { q: "¿Cuántas hojas necesita el árbol para producir una sola manzana?", correct: "Cerca de 50 hojas", incorrect: ["Solo 10 hojas", "Ninguna, crece sola", "Unas 200 hojas"] },
        { q: "¿Qué flor era tan valiosa que se cambiaba por casas enteras?", correct: "El Tulipán", correct_img: "", incorrect: ["La Rosa", "El Girasol", "La Orquídea"] },
        { q: "¿Qué hace el Aloe Vera para sobrevivir meses sin agua?", correct: "Cierra sus poros para no sudar", incorrect: ["Absorbe la humedad del sol", "Congela el agua en su interior", "Se entierra más profundo"] },
        { q: "¿Qué nombre le daban los antiguos egipcios al Aloe Vera?", correct: "Planta de la Inmortalidad", incorrect: ["La Flor Eterna", "El Árbol de Oro", "El Cactus Curativo"] },
        { q: "¿Qué curiosidad tienen los tulipanes después de ser cortados?", correct: "Siguen creciendo hasta 2 centímetros", incorrect: ["Cambian de color al instante", "Se secan en una hora", "Sus hojas se hacen invisibles"] },
        { q: "¿Qué parte de la manzana tiene las semillas?", correct: "Su interior", incorrect: ["Su tallo", "Sus hojas", "Su cáscara"] },
        { q: "¿Qué uso curioso tienen los pétalos de tulipán?", correct: "Son comestibles y se usan en ensaladas", incorrect: ["Sirven para hacer pegamento", "Producen electricidad", "Alejan a las hormigas"] },
        { q: "¿Qué contiene el interior de las hojas de Aloe Vera?", correct: "Un gel sanador", incorrect: ["Agua pura", "Semillas mágicas", "Un polvo curativo"] }
    ];

    let currentQuestions = [];
    let currentQIndex = 0;
    let score = 0; 
    const puntosPorAcierto = 10;
    const totalPreguntasJuego = 5; // Se jugarán 5 preguntas al azar por intento

    // Algoritmo Fisher-Yates para mezclar arreglos de forma eficiente O(n)
    function shuffleArray(array) {
        for (let i = array.length - 1; i > 0; i--) {
            const j = Math.floor(Math.random() * (i + 1));
            [array[i], array[j]] = [array[j], array[i]];
        }
    }

    function initGame() {
        // Clonamos el banco de preguntas y lo mezclamos
        let poolClone = [...questionPool];
        shuffleArray(poolClone);
        
        // Seleccionamos las primeras 5 para este juego
        currentQuestions = poolClone.slice(0, totalPreguntasJuego);
        currentQIndex = 0;
        score = 0;
        
        loadQuestion();
    }

    function loadQuestion() {
        const qData = currentQuestions[currentQIndex];
        document.getElementById("question").innerText = qData.q;
        const opts = document.getElementById("options");
        opts.innerHTML = "";
        
        // Consolidamos respuestas y las mezclamos
        let answers = [{ text: qData.correct, isCorrect: true }];
        qData.incorrect.forEach(inc => {
            answers.push({ text: inc, isCorrect: false });
        });
        shuffleArray(answers);
        
        const colors = ["btn-red", "btn-blue", "btn-yellow", "btn-green"];
        
        // Pintar botones en el DOM
        answers.forEach((ans, index) => {
            const col = document.createElement("div");
            col.className = "col-12 col-md-6";
            
            const btn = document.createElement("button");
            btn.className = "kahoot-btn-3d " + colors[index];
            btn.innerText = ans.text;
            btn.setAttribute("aria-label", "Elegir respuesta: " + ans.text);
            
            btn.onclick = () => {
                const allButtons = opts.querySelectorAll("button");
                allButtons.forEach(b => b.disabled = true);
                checkAnswer(ans.isCorrect);
            };
            
            col.appendChild(btn);
            opts.appendChild(col);
        });
    }

    function checkAnswer(isCorrect) {
        const feedback = document.getElementById("feedback");
        const scoreDisplay = document.getElementById("score-display");

        if (isCorrect) {
            score += puntosPorAcierto;
            scoreDisplay.innerHTML = "<span aria-hidden='true'>⭐</span> " + score + " Pts";
            feedback.innerHTML = "<span aria-hidden='true'>✅</span> ¡Correcto! +" + puntosPorAcierto + " Puntos";
            feedback.style.color = "#15803D"; 
        } else {
            feedback.innerHTML = "<span aria-hidden='true'>❌</span> ¡Uy! Esa no era.";
            feedback.style.color = "#B91C1C"; 
        }
        
        setTimeout(() => {
            currentQIndex++;
            if(currentQIndex < currentQuestions.length) { 
                loadQuestion(); 
                feedback.innerText = ""; 
            } else { 
                mostrarResultadosFinales();
            }
        }, 1800);
    }

    function mostrarResultadosFinales() {
        let mensajeExito = "";
        let emoji = "";
        let maxPuntos = totalPreguntasJuego * puntosPorAcierto;

        if (score === maxPuntos) {
            emoji = "🏆";
            mensajeExito = "¡Ganaste! Eres un experto botánico perfecto. ¡No fallaste ni una!";
        } else if (score >= (maxPuntos / 2)) {
            emoji = "🌟";
            mensajeExito = "¡Muy bien! Tienes buen conocimiento, pero puedes mejorar repasando los datos curiosos.";
        } else {
            emoji = "📚";
            mensajeExito = "¡Sigue practicando! Lee más sobre las plantas en el mapa y vuelve a intentarlo.";
        }

        document.getElementById("game-container").innerHTML = `
            <div style="font-size: 5rem; margin-bottom: 10px;" aria-hidden="true">` + emoji + `</div>
            <h2 class="fw-bold" style="font-size: 2.5rem; color: #15803D;">¡Reto Terminado!</h2>
            
            <div class="mt-4 mb-4" style="background: #FEF3C7; border: 3px dashed #D97706; border-radius: 20px; padding: 20px; display: inline-block;">
                <h3 class="fw-bold m-0" style="font-size: 2rem; color: #B91C1C;">Puntuación Final: ` + score + ` / ` + maxPuntos + `</h3>
            </div>
            
            <p class="text-dark fs-4 px-3 fw-bold">` + mensajeExito + `</p>
            
            <div class="mt-4">
                <button onclick="initGame()" class="btn btn-warning btn-lg rounded-pill px-4 py-3 fw-bold shadow-sm me-2 text-dark border border-dark">
                    <i class="bi bi-arrow-clockwise" aria-hidden="true"></i> Jugar de nuevo
                </button>
                <a href='aventura.jsp' class='btn btn-success btn-lg rounded-pill px-4 py-3 fw-bold shadow-sm border border-dark'>
                    <i class="bi bi-map-fill" aria-hidden="true"></i> Volver al mapa
                </a>
            </div>
        `;
    }
    
    // Iniciar el juego al cargar la página
    initGame();
</script>
</body>
</html>