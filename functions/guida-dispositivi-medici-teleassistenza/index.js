// Pagina con blocchi claim (Claim DM). Il render segue SOLO lo stato dei blocchi replicato dal CRM in D1 (nessun flag env); testo D1 assente -> template statico (fail-closed).
import { servePagina } from '../_lib/claim-render.js';
export const onRequest = (context) => servePagina(context, '/guida-dispositivi-medici-teleassistenza/');
