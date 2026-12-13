<div align="center">

<h1>ibex</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-2E3440?style=flat-square"></a>
<img alt="lang" src="https://img.shields.io/badge/lang-SV-4C6A92?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>lowRISC's RV32 core, the one inside OpenTitan, taken as a black box.</sub>

</div>

<hr>

<h3>Configuration</h3>

<div align="center">
<table>
<tr><th align="center" valign="middle"><small>Knob</small></th><th align="center" valign="middle"><small>Default</small></th><th align="center" valign="middle"><small>Type / Domain</small></th><th align="center" valign="middle"><small>Description</small></th></tr>
<tr><td align="center" valign="middle"><small><code>baseIsa</code></small></td><td align="center" valign="middle"><small><code>BaseIsaRV32I</code></small></td><td align="center" valign="middle"><small><code>['BaseIsaRV32I', 'BaseIsaRV32IorCHERIoT']</code></small></td><td align="center" valign="middle"><small>Parameter baseIsa</small></td></tr>
<tr><td align="center" valign="middle"><small><code>cheriotRevBitmapAddrWidth</code></small></td><td align="center" valign="middle"><small><code>11</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter cheriotRevBitmapAddrWidth</small></td></tr>
<tr><td align="center" valign="middle"><small><code>cheriotRevBitmapBaseAddr</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter cheriotRevBitmapBaseAddr</small></td></tr>
<tr><td align="center" valign="middle"><small><code>csrMimpId</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter csrMimpId</small></td></tr>
<tr><td align="center" valign="middle"><small><code>csrMvendorId</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter csrMvendorId</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dbgHwBreakNum</code></small></td><td align="center" valign="middle"><small><code>1</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter dbgHwBreakNum</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dmAddrMask</code></small></td><td align="center" valign="middle"><small><code>4095</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter dmAddrMask</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dmBaseAddr</code></small></td><td align="center" valign="middle"><small><code>437321728</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter dmBaseAddr</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dmExceptionAddr</code></small></td><td align="center" valign="middle"><small><code>437323784</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter dmExceptionAddr</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dmHaltAddr</code></small></td><td align="center" valign="middle"><small><code>437323776</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter dmHaltAddr</small></td></tr>
<tr><td align="center" valign="middle"><small><code>iCacheScrNumPrinceRoundsHalf</code></small></td><td align="center" valign="middle"><small><code>2</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter iCacheScrNumPrinceRoundsHalf</small></td></tr>
<tr><td align="center" valign="middle"><small><code>lockstepOffset</code></small></td><td align="center" valign="middle"><small><code>1</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter lockstepOffset</small></td></tr>
<tr><td align="center" valign="middle"><small><code>mhpmCounterNum</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter mhpmCounterNum</small></td></tr>
<tr><td align="center" valign="middle"><small><code>mhpmCounterWidth</code></small></td><td align="center" valign="middle"><small><code>40</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter mhpmCounterWidth</small></td></tr>
<tr><td align="center" valign="middle"><small><code>memDataWidth</code></small></td><td align="center" valign="middle"><small><code>32</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter memDataWidth</small></td></tr>
<tr><td align="center" valign="middle"><small><code>pmpGranularity</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter pmpGranularity</small></td></tr>
<tr><td align="center" valign="middle"><small><code>pmpNumRegions</code></small></td><td align="center" valign="middle"><small><code>4</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter pmpNumRegions</small></td></tr>
<tr><td align="center" valign="middle"><small><code>pmpRstMsecCfg</code></small></td><td align="center" valign="middle"><small><code>0</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter pmpRstMsecCfg</small></td></tr>
<tr><td align="center" valign="middle"><small><code>rv32B</code></small></td><td align="center" valign="middle"><small><code>RV32BNone</code></small></td><td align="center" valign="middle"><small><code>['RV32BNone', 'RV32BBalanced', 'RV32BOTEarlGrey', 'RV32BFull']</code></small></td><td align="center" valign="middle"><small>Parameter rv32B</small></td></tr>
<tr><td align="center" valign="middle"><small><code>rv32M</code></small></td><td align="center" valign="middle"><small><code>RV32MFast</code></small></td><td align="center" valign="middle"><small><code>['RV32MNone', 'RV32MSlow', 'RV32MFast', 'RV32MSingleCycle']</code></small></td><td align="center" valign="middle"><small>Parameter rv32M</small></td></tr>
<tr><td align="center" valign="middle"><small><code>rv32ZC</code></small></td><td align="center" valign="middle"><small><code>RV32ZcaZcbZcmp</code></small></td><td align="center" valign="middle"><small><code>['RV32Zca', 'RV32ZcaZcb', 'RV32ZcaZcmp', 'RV32ZcaZcbZcmp']</code></small></td><td align="center" valign="middle"><small>Parameter rv32ZC</small></td></tr>
<tr><td align="center" valign="middle"><small><code>regFile</code></small></td><td align="center" valign="middle"><small><code>RegFileFF</code></small></td><td align="center" valign="middle"><small><code>['RegFileFF', 'RegFileFPGA', 'RegFileLatch']</code></small></td><td align="center" valign="middle"><small>Parameter regFile</small></td></tr>
<tr><td align="center" valign="middle"><small><code>rndCnstLfsrSeed</code></small></td><td align="center" valign="middle"><small><code>2891135988</code></small></td><td align="center" valign="middle"><small><code>int</code></small></td><td align="center" valign="middle"><small>Parameter rndCnstLfsrSeed</small></td></tr>
<tr><td align="center" valign="middle"><small><code>branchPredictor</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle branchPredictor</small></td></tr>
<tr><td align="center" valign="middle"><small><code>branchTargetALU</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle branchTargetALU</small></td></tr>
<tr><td align="center" valign="middle"><small><code>dbgTriggerEn</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle dbgTriggerEn</small></td></tr>
<tr><td align="center" valign="middle"><small><code>iCache</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle iCache</small></td></tr>
<tr><td align="center" valign="middle"><small><code>iCacheECC</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle iCacheECC</small></td></tr>
<tr><td align="center" valign="middle"><small><code>iCacheScramble</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle iCacheScramble</small></td></tr>
<tr><td align="center" valign="middle"><small><code>iCacheTweakInfection</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle iCacheTweakInfection</small></td></tr>
<tr><td align="center" valign="middle"><small><code>memECC</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle memECC</small></td></tr>
<tr><td align="center" valign="middle"><small><code>pmpEnable</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle pmpEnable</small></td></tr>
<tr><td align="center" valign="middle"><small><code>rv32E</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle rv32E</small></td></tr>
<tr><td align="center" valign="middle"><small><code>secureIbex</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle secureIbex</small></td></tr>
<tr><td align="center" valign="middle"><small><code>writebackStage</code></small></td><td align="center" valign="middle"><small><code>False</code></small></td><td align="center" valign="middle"><small><code>bool</code></small></td><td align="center" valign="middle"><small>Feature toggle writebackStage</small></td></tr>
</table>
</div>

<hr>

<h3>Usage</h3>

```console
$ ran lint ibex
$ ran test ibex
$ ran export ibex -f rdl
```

<hr>

<h3>License</h3>

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
