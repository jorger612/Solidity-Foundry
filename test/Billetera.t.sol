// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import "forge-std/StdError.sol";
import {Test, console} from "forge-std/Test.sol";
import "../src/Billetera.sol";

contract BilleteraTest is Test {
    Billetera public billetera;

    function setUp() public {
        billetera = new Billetera();
    }

    // Test para verificar que el owner es quien despliega el contrato
    function testSetOwner() public {
        billetera.setOwner(address(1));
        assertEq(billetera.owner(), address(1));
    }

    /*function testSetOwner_RevertsWhenNotOwner() public {
        vm.expectRevert();
        vm.prank(address(1));
        billetera.setOwner(address(1));
    }*/

    function testSetOwner_RevertsWhenCalledAgainByNewOwner() public {
        // Primero, cambiamos el owner a address(1)
        billetera.setOwner(address(1));

        // Luego, usamos vm.prank para simular la llamada del nuevo owner
        vm.prank(address(1));

        // Usamos vm.expectRevert() justo antes de la llamada que esperamos que falle.
        // La prueba solo pasará si la siguiente línea hace revert.
        vm.expectRevert();
        billetera.setOwner(address(1));

        vm.startPrank(address(1));
        billetera.setOwner(address(1));
        billetera.setOwner(address(1));
        billetera.setOwner(address(1));
        vm.stopPrank();
    }
}
