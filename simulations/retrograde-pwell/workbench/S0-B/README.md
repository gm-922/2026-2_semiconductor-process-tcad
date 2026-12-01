# S0-B — Workbench 문헌 레시피 재현 (2026-12-01)

## 목적
Hsu et al. (2002), Sample 2의 다중 에너지 B 주입 및 열처리 레시피를 기존 S0-A Workbench 구조에서 재현하고, 기존 팀원 계산 및 문헌 Fig. 4의 SIMS 피크 위치와 비교한다.

## 실행 조건
- AdvancedCalibration; p형 Si, 초기 B 5E15 cm⁻³; x=0~4 µm, y=-0.1~0.1 µm.
- grid_nm=5 (0~2.5 µm), 하단 spacing 20 nm; y spacing 0.1 µm.
- tilt 7°, rotation 22°; 아래 순서대로 연속 주입.

| Energy (keV) | Dose (cm⁻²) |
|---:|---:|
|1500|3E13|
|800|3E13|
|180|1E13|
|100|7E12|
|15|6E12|

총 Dose 8.3E13 cm⁻². 최종 furnace 950°C 30분. 원본 주석은 N₂이나 명령에 분위기 명시 없음.

## Workbench 및 결과
사용자가 실행 완료를 확인했다. 화면상 grid_nm=5, 결과 노드 n10. BTotal 그래프(n10_S0B_BTotal.plx)는 깊이 방향 로그 농도 축으로 표시되었다.

### Workbench 설정 화면

![S0-B Workbench — grid_nm=5, n10](workbench.png)

### BTotal 도핑 프로파일

![S0-B BTotal depth profile](profile.png)

*그림: 5회 B 주입 및 950°C 30분 열처리 후 전체 Boron 농도 (로그 축).*

|항목|기존 팀원 TCAD|이번 그래프 육안 판독|문헌 근사값(팀원 보고)|
|---|---:|---:|---:|
|800 keV 관련 피크|1.54 µm|약 1.54 µm|약 1.6 µm|
|1500 keV 관련 피크|2.31 µm|약 2.31 µm|약 2.5 µm|
|골|1.03 µm|약 1.02 µm|0.9~1.0 µm|

깊은 영역의 두 피크 및 골, 기판 농도 약 5E15 cm⁻³로 수렴하는 꼬리가 기존 결과와 시각적으로 유사하다. 정량 오차는 원시 PLX/CSV 없이 확정하지 않는다. SIMS 비교에는 기판을 포함한 BTotal을 사용한다.

## 파일
- [Workbench 실행 CMD](sprocess_fps.cmd)
- [박경록 팀원 원본 CMD](../../original-data/TCAD_run/decks/S0_R1repro.cmd)

## 한계
이번 실행 로그 및 PLX/CSV는 미제공. 1500 keV 모델 테이블 경고 여부 및 실제 물리 모델 세부 설정은 로그 확인 필요. 문헌 원문 독립 검증 및 전체 프로파일 정량 검증은 미완료. S0-B의 문헌 재현용 총 Dose는 후속 Box-like 설계의 1E13 cm⁻²와 다르다.
