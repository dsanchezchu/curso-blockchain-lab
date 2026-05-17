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

    mapping(uint => Boxeador) public boxeadores;

    uint256 public cantidad;

    address public dirContrato = 0xd9145CCE52D386f254917e481eB44e9943F39138;

    modifier soloEjecutor() {
        console.log("Ejecutado por: 000258084 - Diego Sanchez Chuquimango");
        _;
    }

    constructor() soloEjecutor {
    }

    function agregarElemento(uint _id, string memory _nombre, uint _golpes) public soloEjecutor {
        require(boxeadores[_id].id == 0, "Boxeador con ese ID ya existe");
        require(bytes(_nombre).length > 0, "El nombre no puede ser vacio");

        Boxeador memory nuevo = Boxeador(_id, _nombre, _golpes, true);
        boxeadores[_id] = nuevo;

        cantidad++;
    }

    function contarElementos() public view soloEjecutor returns (uint256) {
        return cantidad;
    }

    function inactivarElemento(uint _id) public soloEjecutor {
        require(boxeadores[_id].id != 0, "Boxeador no existe");
        boxeadores[_id].estado = false;
    }

    function pintarElementoActivo(uint _id) public view soloEjecutor {
        require(boxeadores[_id].id != 0, "Boxeador no existe");
        if (boxeadores[_id].estado == true) {
            console.log("Boxeador activo:", boxeadores[_id].id, boxeadores[_id].nombre);
        }
    }
}
