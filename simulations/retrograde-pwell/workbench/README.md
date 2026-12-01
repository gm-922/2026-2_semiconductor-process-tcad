# Sentaurus Workbench — 단계별 시뮬레이션 요약

평판 Si에서 다중 에너지 Boron 이온주입과 열처리에 따른 Box-like 도핑 프로파일을 분석하기 위한 Workbench 재현 기록이다.

## 단계별 비교 대상 및 확인 목적

| 단계 | 연구 내용 | 무엇을 비교하는가? | 무엇을 확인하는가? |
|---|---|---|---|
| [S0-A](S0-A/README.md) | Grid 수렴성 검증 | 동일한 400 keV 단일 주입에서 Mesh 2 nm vs 5 nm | 격자 간격에 따른 농도 분포 차이와 5 nm 격자의 사용 적합성 |
| [S0-B](S0-B/README.md) | 문헌 기반 모델 검증 | Hsu et al. (2002)의 SIMS 결과 vs TCAD 문헌 레시피 재현 | 주입 모델의 물리적 타당성: 농도 피크·골 위치 및 분포 형태 |
| [S1](S1_Single_Implant/README.md) | 단일 에너지 주입 | 동일 Dose에서 에너지별 단일 주입; 400 keV의 추가 Dose 조건 | 주입 깊이·분포 폭 및 다중 주입 에너지 후보 검토 |
| [S2](S2_Multi_Implant/README.md) | 주입 횟수별 Box-like 형성 | 동일 총 Dose에서 1~5회 다중 에너지 주입 직후 분포 | 에너지·Dose 조합에 따른 목표 구간 평탄도 및 표면 저농도 유지 |
| [S3](S3_RTA_Comparison/README.md) | RTA 수행 방식 비교 | 3·4·5회 주입별 열처리 없음 / 매회 RTA(A) / 최종 1회 RTA(B) / 동일 누적 시간의 최종 RTA(C) | RTA 수행 방식 및 누적 시간이 Box 평탄도와 농도 분포에 미치는 영향 |
| [S4a](S4a_TED_Comparison/README.md) | TED 영향 분석 | 4회 주입에서 RTA 방식별 기본 확산 모델(TED ON) vs Fermi(TED OFF) | 과도 증속 확산이 RTA 방식 비교 결과에 영향을 주는 정도 |
| [S4b](S4b_Thermal_Budget/README.md) | Thermal Budget 분석 | 1·4·5회 주입에서 짧은 RTA와 장시간 열처리 조건 비교; 4·5회에서 매회 Furnace도 비교 | 열예산 증가에 따른 평탄도·표면 농도 변화 및 장시간 열처리의 다중 주입 대체 가능성 |

## 연구 흐름

**수치적 신뢰성 검토(S0-A) → 물리 모델 검토(S0-B) → 단일 에너지 주입 특성(S1) → 주입 횟수별 Box-like 형성(S2) → 주입 후 열처리 방식 비교(S3) → TED 영향 검토(S4a) → 열예산의 효과와 한계 분석(S4b)**

기존 팀원 자료는 [전체 연구 개요](../README.md)에서 확인할 수 있다.

각 단계 링크에서 Workbench 설정, 실제 제공 CMD, BTotal 프로파일 및 결과 해석을 확인할 수 있다. 현재 보관된 그래프의 정성적 비교와 기존 레퍼런스 수치를 구분하며, 원시 PLX/CSV 및 로그를 이용한 정량·모델 검증은 각 단계의 상세 기록을 따른다.
