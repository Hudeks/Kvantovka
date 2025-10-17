#!/usr/bin/env wolframscript
(* ::Package:: *)

(* ::Input:: *)
(*M=1;*)
(*\[CapitalOmega]=1;*)
(*h=1;*)
(*b=10;*)
(*h=0.2;*)
(**)
(*x4[m_,n_]:=Power[h/(2*M*\[CapitalOmega]),2](Sqrt[(n+1)(n+2)(n+3)(n+4)]*KroneckerDelta[m,(n+4)]+Sqrt[n(n-1)(n-2)(n-3)]*KroneckerDelta[m,n-4]+(6*n*n+6*n+3)KroneckerDelta[m,n]+(4n+6)Sqrt[(n+1)(n+2)]*KroneckerDelta[m,n+2]+(4n-2)Sqrt[(n)(n-1)]*KroneckerDelta[m,n-2])*)
(*H[m_,n_]:=h*\[CapitalOmega]*(n+1/2)*KroneckerDelta[m,n]+1/8*b*x4[m,n]*)
(**)


(* ::Input:: *)
(*HMatrix[max_]:=Table[H[m,n],{m,0,max},{n,0,max}]*)


(* ::Input:: *)
(*HMatrix[3]//MatrixForm*)


(* ::Input:: *)
(*Reverse[N[Eigenvalues[HMatrix[20]]]]*)


(* ::Input:: *)
(**)


(* ::Input:: *)
(*Tabu\:013e\[OHat]\[CHacek]ka=Table[N[Reverse[Eigenvalues[HMatrix[i]]],10],{i,3,23}];*)


(* ::Input:: *)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE0=Table[Tabu\:013e\[OHat]\[CHacek]ka[[i,1]],{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}];*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE1=Table[Tabu\:013e\[OHat]\[CHacek]ka[[i,2]],{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}];*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE2=Table[Tabu\:013e\[OHat]\[CHacek]ka[[i,3]],{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}];*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE3=Table[Tabu\:013e\[OHat]\[CHacek]ka[[i,4]],{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}];*)
(**)
(**)


(* ::Input:: *)
(**)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE0*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE1*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE2*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE3*)


(* ::Input:: *)
(*ListLogPlot[Tabu\:013e\[OHat]\[CHacek]kaPreE0]*)
(*ListLogPlot[Tabu\:013e\[OHat]\[CHacek]kaPreE1]*)
(*ListLogPlot[Tabu\:013e\[OHat]\[CHacek]kaPreE2]*)
(*ListLogPlot[Tabu\:013e\[OHat]\[CHacek]kaPreE3]*)
(**)


(* ::Input:: *)
(**)
(*HSpectral2=-Power[h,2]/2*M*D[u[x],{x,2}]+1/2*M*Power*Power[x,2]*u[x]+1/8*b*Power[x,4]*u[x];*)


(* ::Input:: *)
(*Sort[NDEigenvalues[HSpectral2,u[x],{x,-100,100},15,Method->{"SpatialDiscretization"->{"Finite","MeshOptions"->{"MaxCellMeasure"->0.01}}}]]*)
