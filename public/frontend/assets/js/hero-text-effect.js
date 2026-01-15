// Wait for DOM to be ready
document.addEventListener('DOMContentLoaded', function() {
    var words = document.getElementsByClassName('word');

    // Check if words exist and have length
    if (words.length === 0) {
        return; // Exit if no word elements found
    }

if ($(".direction-rtl")[0]){
    isRtl = 1;
} else {
    isRtl = 0;
}

var wordArray = [];
var currentWord = 0;

// Check if currentWord is valid before accessing style
if (words[currentWord]) {
    words[currentWord].style.opacity = 1;
    for (var i = 0; i < words.length; i++) {
        splitLetters(words[i],isRtl);
    }
}

function changeWord() {
    // Check if wordArray has content
    if (wordArray.length === 0) {
        return;
    }
    
    var cw = wordArray[currentWord];
    var nw = currentWord == words.length-1 ? wordArray[0] : wordArray[currentWord+1];
    
    // Check if cw and nw exist
    if (!cw || !nw) {
        return;
    }
    
    for (var i = 0; i < cw.length; i++) {
        animateLetterOut(cw, i);
    }

    for (var i = 0; i < nw.length; i++) {
        nw[i].className = 'letter behind';
        if (nw[0] && nw[0].parentElement) {
            nw[0].parentElement.style.opacity = 1;
        }
        animateLetterIn(nw, i);
    }

    currentWord = (currentWord == wordArray.length-1) ? 0 : currentWord+1;
}

function animateLetterOut(cw, i) {
    setTimeout(function() {
        if (cw && cw[i]) {
            cw[i].className = 'letter out';
        }
    }, i*80);
}

function animateLetterIn(nw, i) {
    setTimeout(function() {
        if (nw && nw[i]) {
            nw[i].className = 'letter in';
        }
    }, 340+(i*80));
}

function splitLetters(word,isRtl) {
    var content = word.innerHTML;
    if(isRtl){
        content = content.split("").reverse().join("");
    }
    word.innerHTML = '';
    var letters = [];
    for (var i = 0; i < content.length; i++) {
        var letter = document.createElement('span');
        letter.className = 'letter';
        letter.innerHTML = content.charAt(i);
        word.appendChild(letter);
        letters.push(letter);
    }

    wordArray.push(letters);
}

// Only start the animation if we have words to animate
if (wordArray.length > 0) {
    changeWord();
    setInterval(changeWord, 3000);
}
});
