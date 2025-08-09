// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

contract ConsoleTest is Test {
    function testLog() public view {
        //console.log("Log desde Prueba", 333);
        console.log("Log desde Prueba: %s %d", "Cadena", 333);
        console.log("This is a test log.");
        console.log("Current block number:", block.number);
        console.log("Current timestamp:", block.timestamp);

        // Prueba de Error
        int256 x = -1;
        //console.log("This is a test log with an error: %s", x);
        console.log(x);
    }
}
