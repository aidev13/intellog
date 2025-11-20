const checkbox_yes = document.getElementById('rma_yes');
const rma_form = document.getElementById('rma_yes_clicked')


checkbox_yes.addEventListener('click', () => {
    if (checkbox_yes.checked) {
    
    rma_form.innerHTML = `
    <form>
        <p>RMA case number</p>
        <input type="text">
    </form>
    `
} else {
    rma_form.innerHTML = ''
}

})
