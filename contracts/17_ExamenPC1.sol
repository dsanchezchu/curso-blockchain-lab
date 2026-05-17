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

    modifier soloEjecutor() {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
        _;
    }

    constructor() soloEjecutor {
    }

    function agregarElemento(uint _id, string memory _nombre, uint _golpes) public soloEjecutor {
        for (uint i = 0; i < boxeadores.length; i++) {
            require(boxeadores[i].id != _id, "Boxeador con ese ID ya existe");
        }
        require(bytes(_nombre).length > 0, "El nombre no puede ser vacio");
        Boxeador memory nuevo = Boxeador(_id, _nombre, _golpes, true);
        boxeadores.push(nuevo);
    }

    function contarElementos() public view soloEjecutor returns (uint) {
        return boxeadores.length;
    }

    function inactivarElemento(uint _posicion) public soloEjecutor {
        require(_posicion < boxeadores.length, "Posicion invalida");
        boxeadores[_posicion].estado = false;
    }

    // Parte 4b: ultimo hex del contrato es 8, rango [0-8] → pintarElementosActivos
    function pintarElementosActivos() public view soloEjecutor {
        for (uint i = 0; i < boxeadores.length; i++) {
            if (boxeadores[i].estado == true) {
                console.log("Boxeador activo:", boxeadores[i].id, boxeadores[i].nombre);
            }
        }
    }
}
