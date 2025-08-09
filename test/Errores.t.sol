// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/Errores.sol";

contract ErroresTest is Test {
    Errores public err;

    function setUp() public {
        err = new Errores();
    }

    function test_RevertIf_throwError() public {
        vm.expectRevert(bytes("No Autorizado"));
        err.throwError();
    }

    function testRevert() public {
        vm.expectRevert();
        err.throwError();
    }

    function testRequireMessage() public {
        vm.expectRevert(bytes("No Autorizado"));
        err.throwError();
    }

    function testRevertCustomError() public {
        vm.expectRevert(Errores.NoAutorizado.selector);
        err.throwCustomError();
    }

    function testErrorLabel() public pure {
        assertEq(uint256(1), uint256(1), "Esta OK");
        assertEq(uint256(1), uint256(1), "Esta OK 2");
        assertEq(uint256(3), uint256(1), "Esta OK 3");
        assertEq(uint256(1), uint256(1), "Esta OK 4");
        assertEq(uint256(1), uint256(1), "Esta OK 5");
    }
}
