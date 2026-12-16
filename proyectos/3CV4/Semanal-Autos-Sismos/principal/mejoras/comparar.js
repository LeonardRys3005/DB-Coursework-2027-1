/* Comprobación opcional contra el motor publicado. Se ejecuta con Node.js 18 o posterior.
   Los JSON y nearest-parent.js deben proceder del checkout de referencia. */
'use strict';
const fs = require("node:fs");
const path = require("node:path");
if (!process.argv[2] || !process.argv[3]) throw Error("Uso: node comparar.js CARPETA_SEQUENCES roles.json");
const root = path.resolve(process.argv[2]);
const motor = require(path.join(root, "nearest-parent.js"));
const datos = f => JSON.parse(fs.readFileSync(path.join(root,"data", f), "utf8"));
const input = datos("inputs_4_5.json").sources;
const corte = datos("calibration.json").cuts["4.5"];
const roles = JSON.parse(fs.readFileSync(process.argv[3], "utf8"));
let total = 0;
for (const fuente of ["ssn","usgs"]) {
    const filas = input[fuente];
    const res = motor.search(filas,{backend:"reference",w:1,d:1.6,q:0.5});
    const js = motor.families(res,filas,corte[fuente].threshold_log10);
    for (let i=0; i<filas.length; i++) {
        if (roles[filas[i].record_id] !== js.roles[i]) throw Error("Rol distinto en "+filas[i].record_id);
        total++;
    }
    console.log(fuente.toUpperCase()+"  "+filas.length+" roles coincidentes");
}
if (total!==Object.keys(roles).length) throw Error("El número de roles no coincide.");
console.log("Total  "+total+" de "+total+" roles coincidentes con nearest-parent.js");
