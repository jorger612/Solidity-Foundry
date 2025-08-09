// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/StdError.sol";
import "forge-std/Test.sol";
import "../src/HolaMundo.sol";

contract HolaMundoTest is Test {
    HolaMundo public holaMundo;

    function setUp() public {
        holaMundo = new HolaMundo();
    }

    function test_ObtenerMensaje() public view {
        string memory mensaje = holaMundo.obtenerMensaje();
        assertEq(mensaje, "Hola Mundo Desde Foundry");
    }

    function test_ActualizarMensaje() public {
        string memory nuevoMensaje = "Nuevo Mensaje";
        holaMundo.actualizarMensaje(nuevoMensaje);
        string memory mensajeActualizado = holaMundo.obtenerMensaje();
        assertEq(mensajeActualizado, nuevoMensaje);
    }
}
