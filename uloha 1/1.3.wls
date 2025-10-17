#!/usr/bin/env wolframscript
(* ::Package:: *)

(* ::Input:: *)
(*M=1;*)
(*\[CapitalOmega]=1;*)
(*a=1;*)
(*b=1;*)
(*h=0.2;*)
(**)
(*x4[m_,n_]:=Power[h/(2*M*\[CapitalOmega]),2](Sqrt[(n+1)(n+2)(n+3)(n+4)]*KroneckerDelta[m,(n+4)]+Sqrt[n(n-1)(n-2)(n-3)]*KroneckerDelta[m,n-4]+(6*n*n+6*n+3)KroneckerDelta[m,n]+(4n+6)Sqrt[(n+1)(n+2)]*KroneckerDelta[m,n+2]+(4n-2)Sqrt[(n)(n-1)]*KroneckerDelta[m,n-2])*)
(*x2[m_,n_]:=h/(2*M*\[CapitalOmega])*(Sqrt[n(n-1)]*KroneckerDelta[m,n-2]+Sqrt[(n+1)(n+2)]KroneckerDelta[m,n+2]+(2n+1) *KroneckerDelta[m,n])*)
(*HApostrophe[m_,n_]:=h*\[CapitalOmega]*(n+1/2)*KroneckerDelta[m,n]-1/2*(a+M*Power[\[CapitalOmega],2])*x2[m,n]+1/8*b*x4[m,n]*)
(*HApostropheMatrix[max_]:=Table[HApostrophe[m,n],{m,0,max},{n,0,max}]*)
(*Tabu\:013e\[OHat]\[CHacek]kaApostrof=Table[N[Sort[Eigenvalues[HApostropheMatrix[i]]],10],{i,3,50}];*)
(*Tabu\:013e\[OHat]\[CHacek]kaApostrof;*)
(**)


(* ::Input:: *)
(*Sort[Eigenvalues[Table[HApostrophe[m,n],{m,0,7},{n,0,7}]]]//MatrixForm*)
(*Table[h*\[CapitalOmega]*(n+1/2)*KroneckerDelta[m,n],{m,0,7},{n,0,7}]//MatrixForm*)


(* ::Input:: *)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE0E1=Table[{Tabu\:013e\[OHat]\[CHacek]kaApostrof[[i,1]],Tabu\:013e\[OHat]\[CHacek]kaApostrof[[i,2]]},{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}]*)
(*Tabu\:013e\[OHat]\[CHacek]kaPreE2E3=Table[{Tabu\:013e\[OHat]\[CHacek]kaApostrof[[i,3]],Tabu\:013e\[OHat]\[CHacek]kaApostrof[[i,4]]},{i,1,Length[Tabu\:013e\[OHat]\[CHacek]ka]}]*)
(**)


(* ::Input:: *)
(*HSpectral3=-Power[h,2]/2*M*D[u[x],{x,2}]-1/2*a*Power[x,2]*u[x]+1/8*b*Power[x,4]*u[x];*)


(* ::Input:: *)
(*Sort[NDEigenvalues[HSpectral3,u[x],{x,-100,100},15,Method->{"SpatialDiscretization"->{"FiniteElement","MeshOptions"->{"MaxCellMeasure"->0.01}}}]]*)


(* ::Input:: *)
(*Sort[NDEigenvalues[HSpectral3,u[x],{x,-5,5},15]]*)
