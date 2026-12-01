# S4a — TED 영향 분석 (Workbench)

**2026-12-01 | 실행 완료(사용자 확인) · 프로파일 육안 검토 · 모델 및 정량 검증 필요**

## 1. 목적
결과분석·해석 v2의 4-4(그림 10)를 재현한다. 4회 다중 에너지 Boron 주입에서 매회 RTA(A), 최종 1회 RTA(B)에 대한 확산 모델의 영향을 비교한다. Case C는 추가 비교 조건이다.

> **CMD 갱신:** 재첨부된 CMD에서 `AdvancedCalibration` 명령을 확인했다. 기존 누락본은 Git 이력에 보존된다. TED=0은 Fermi를 명시하고 TED=1은 AdvancedCalibration 기본 모델을 유지한다. 제공 그래프가 갱신 CMD로 실행된 것인지는 로그 또는 전처리 CMD로 확인 필요.

## 2. 공통 공정 조건

| 항목 | 설정 |
|---|---|
| 기판 | p형 Si, 초기 B 5E15 cm⁻³ |
| Mesh | x=0~2.5 µm: 5 nm 설정, x=4 µm: 20 nm; y=−0.1~0.1 µm, spacing 0.1 µm |
| 주입 | Boron, tilt 7°, rotation 22° |
| 총 Dose | 1E13 cm⁻² |
| 목표 구간 | 0.5~1.5 µm, 목표 농도 1E17 cm⁻³ |
| RTA 온도 | 1000°C |

| 순서 | Energy (keV) | Dose (cm⁻²) |
|---:|---:|---:|
|1|700|2.2597E12|
|2|500|3.0677E12|
|3|300|2.2235E12|
|4|200|2.4491E12|

## 3. Workbench 구성

| Parameter | Values |
|---|---|
| grid_nm | 5 |
| N_implant | 4 |
| RTA_case | 1, 2, 3 |
| TED | 0, 1 |

| Case | 열처리 방식 | 누적 시간 |
|---|---|---:|
|1 (A)|매회 10초 RTA|40 s|
|2 (B)|최종 1회 10초 RTA|10 s|
|3 (C)|최종 1회 40초 RTA|40 s|

TED=0: `pdbSet Silicon Dopant DiffModel Fermi`. TED=1: AdvancedCalibration 기본 모델 유지(기존 레퍼런스의 ChargedPair 적용 여부는 로그 확인 필요). 총 6개 조건 구성.

<p align="center"><img src="workbench.png" width="570" alt="S4a Workbench parameter settings"></p>

*그림 1. Workbench 설정: 4회 주입, RTA Case 1~3, TED 0/1.*

## 4. 결과 — BTotal 프로파일

그림 10 재현용 A/B 비교 4곡선. Case C는 그래프에 포함되지 않는다.

| 색상 | 파일명 (PLX) | 조건 |
|---|---|---|
|빨강|n47_N4_Case1_TED0_BTotal.plx|A, TED=0|
|초록|n50_N4_Case2_TED0_BTotal.plx|B, TED=0|
|파랑|n58_N4_Case1_TED1_BTotal.plx|A, TED=1|
|청록|n59_N4_Case2_TED1_BTotal.plx|B, TED=1|

![S4a TED ON/OFF BTotal profile](s4-A_TED.png)

*그림 2. Case A/B의 TED 0/1 조건별 BTotal 중첩 프로파일 (로그 축).*

X축 깊이 0~2.5 µm, Y축 전체 B 농도 1E14~1E18 cm⁻³ (로그). 네 곡선은 거의 겹치며 목표 구간 내 봉우리와 골의 위치가 유사하다. 기판 깊은 쪽에서는 약 5E15 cm⁻³로 수렴한다. 로그 그래프만으로 미세한 차이 또는 TED 모델 적용 여부를 확정할 수 없다.

## 5. 기존 레퍼런스와 비교

| 비교 | 박경록 팀원 기존 보고값 | 이번 결과 |
|---|---:|---|
|A: TED ON/OFF 최대 농도 차이|3.1%|정량 미검증|
|B: TED ON/OFF 최대 농도 차이|3.2%|정량 미검증|

기존 유의차 기준은 목표 농도 대비 최대 차이 5% 또는 NU 차이 0.02이다. 기존 연구에서는 TED 영향이 작았으나 이번 그래프에서 같은 수치를 얻었다고 단정하지 않는다. 모델 확인 후 PLX/CSV를 공통 깊이 좌표로 비교하여 최대 절대 차이를 1E17 cm⁻³로 나누고 백분율로 환산한다.

## 6. 파일 및 후속 확인
- [사용자 제공 CMD](s4-A_TED_Comparison.cmd)
- [기존 원본 실행 덱](../../original-data/TCAD_run/decks2)
- [S3 RTA 비교](../S3_RTA_Comparison/README.md)

사용자가 업로드한 Workbench 및 BTotal 프로파일 이미지 두 장을 원본 그대로 본문에 연결하였다. 원시 PLX/CSV와 로그는 미제공. 갱신 CMD의 AdvancedCalibration 명령은 확인되었으나 기존 그래프와 실행 덱의 대응 및 실제 확산 모델은 로그 확인이 필요하다.
