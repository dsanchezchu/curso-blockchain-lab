// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "hardhat/console.sol";

contract Box000258084 {

    struct Boxeador {
        uint id;
        string nombre;
        uint golpes;
        bool estado;
    }

    Boxeador[] public boxeadores;

    address public dirContrato = 0x7EF2e0048f5bAeDe046f6BF797943daF4ED8CB47;

    constructor() {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
    }

    function agregarElemento(uint _id, string memory _nombre, uint _golpes) public {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
        Boxeador memory nuevo = Boxeador(_id, _nombre, _golpes, true);
        boxeadores.push(nuevo);
    }

    function contarElementos() public view returns (uint) {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
        return boxeadores.length;
    }
}
