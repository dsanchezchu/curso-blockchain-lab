// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract Box000258084 {

    struct Boxeador {
        uint id;
        string nombre;
        uint golpes;
        uint victorias;
    }

    Boxeador[] public boxeadores;

    constructor() {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
    }
}
