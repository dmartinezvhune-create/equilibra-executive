// uso: node verificar.js <ruta index.html> <contraseña>  -> imprime ABRE o NO_ABRE
const {chromium}=require('playwright');
(async()=>{const [f,pw]=process.argv.slice(2);const b=await chromium.launch({executablePath:process.env.PW_EXEC||'/opt/pw-browsers/chromium'}).catch(()=>chromium.launch());
const p=await b.newPage();await p.goto('file://'+require('path').resolve(f));await p.fill('input[type=password]',pw);await p.click('button[type=submit], input[type=submit]');await p.waitForTimeout(5000);
const ok=await p.evaluate(()=>!!document.querySelector('#resumen'));console.log(ok?'ABRE':'NO_ABRE');await b.close()})();
