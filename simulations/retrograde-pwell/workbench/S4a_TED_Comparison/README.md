# S4a — TED 영향 분석 (Workbench)

**2026-12-01 | 실행 완료(사용자 확인) · 프로파일 육안 검토 · 모델 및 정량 검증 필요**

## 1. 목적
결과분석·해석 v2의 4-4(그림 10)를 재현한다. 4회 다중 에너지 Boron 주입에서 매회 RTA(A), 최종 1회 RTA(B)에 대한 확산 모델의 영향을 비교한다. Case C는 추가 비교 조건이다.

> **재현성 주의:** 제공 CMD에는 AdvancedCalibration 관련 주석만 있고 실제 `AdvancedCalibration` 실행 명령이 누락되어 있다. TED=0은 Fermi를 명시하지만 TED=1은 모델을 변경하지 않는다. 따라서 TED=1을 ChargedPair로 확정할 수 없으며 기존 원본과 동일한 물리 모델을 사용했는지 실행 로그 또는 전처리 CMD 확인이 필요하다. 제공 CMD는 수정하지 않고 보관한다.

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

TED=0: `pdbSet Silicon Dopant DiffModel Fermi`. TED=1: 변경 명령 없음(기본 모델, 확인 필요). 총 6개 조건 구성.

<!-- IMAGE: workbench.png -->

## 4. 결과 — BTotal 프로파일

그림 10 재현용 A/B 비교 4곡선. Case C는 그래프에 포함되지 않는다.

| 색상 | 파일명 (PLX) | 조건 |
|---|---|---|
|빨강|n47_N4_Case1_TED0_BTotal.plx|A, TED=0|
|초록|n50_N4_Case2_TED0_BTotal.plx|B, TED=0|
|파랑|n58_N4_Case1_TED1_BTotal.plx|A, TED=1|
|청록|n59_N4_Case2_TED1_BTotal.plx|B, TED=1|

<!-- IMAGE: s4-A_TED.png -->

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

이미지 두 장은 채팅에서 확인했으며 GitHub 바이너리 업로드 및 본문 연결은 미완료. 원시 PLX/CSV와 로그는 미제공. 특히 AdvancedCalibration 누락을 확인한 뒤 필요시 별도 수정본으로 재실행하고 기존 기록을 보존한다.
