import './Utils/long-safe.js';
import makeWASocket from './Socket/index.js';
import chalk from "chalk";
console.log(chalk.hex("#00FFFF")(`
 ____  _  ____   ________   _ _____ _____ 
/ ___|| |/ /\ \ / /__  / | | | ____| ____|
\___ \| ' /  \ V /  / /| |_| |  _| |  _|  
 ___) | . \   | |  / /_|  _  | |___| |___ 
|____/|_|\_\  |_| /____|_| |_|_____|_____|
¤═―— ⎧ 𝐁𝐀𝐈𝐋𝐄𝐘𝐒 ⎭ ⊱―—═¤
`));
console.log(chalk.hex("#00c2ff")("SkyZhee — a Baileys-based WhatsApp Web library\n"));
console.log(chalk.gray("Stay updated with the latest SkyZhee Official & Baileys news:"));
console.log(chalk.hex("#6f00f")("Follow t.me/XynSix7 For More Updates"));
export * from '../WAProto/index.js';
export * from './Utils/index.js';
export * from './Types/index.js';
export * from './Defaults/index.js';
export * from './WABinary/index.js';
export * from './WAM/index.js';
export * from './WAUSync/index.js';
export * from './Store/index.js';
export { makeWASocket };
export default makeWASocket;