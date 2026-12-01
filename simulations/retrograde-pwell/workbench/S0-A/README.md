# S0-A — Workbench Grid 수렴성 재현

- 구현일: 2026-11-25 (S0-A 진행 대화 기준)
- 완료 자료 제출일: 2026-12-01
- 상태: 사용자 실행 완료 확인, BTotal 중첩 그래프 확보
- 기준: 박경록 팀원 제공 S0 grid 2 nm / 5 nm 레시피. 기존 SIM-000의 SWB 파라미터 구조를 재사용하고 원본 조건을 유지했다.

## 목적 및 조건

400 keV B 단일 주입 직후의 깊이별 농도 분포에 대한 격자 간격 민감도를 확인한다. AdvancedCalibration, p형 Si 초기 B 5E15 cm⁻³, Dose 1E12 cm⁻², tilt 7°, rotation 22°, RTA 없음. 깊이 0–4 µm, y −0.1–0.1 µm, y 간격 0.1 µm. x 0–2.5 µm에서 2/5 nm 비교, 하단 20 nm. 2 nm를 비교 기준으로 사용한다.

| 노드 | energy_keV | grid_nm |
|---|---:|---:|
| n13 | 400 | 2 |
| n14 | 400 | 5 |

## Workbench 및 입력 덱

![실제 Workbench 설정](workbench.png)

[사용자 제공 실행 CMD](Grid%20Convergence.cmd)

## 결과 및 해석

![BTotal 중첩 그래프](profile.png)

두 BTotal 곡선은 표시 범위에서 육안상 거의 중첩된다. 피크는 약 0.9 µm, 약 3×10¹⁶ cm⁻³이며 깊은 영역에서 초기 B 농도 5×10¹⁵ cm⁻³에 접근한다(그림 판독 근사). 5 nm 격자 사용 가능성을 정성적으로 뒷받침하지만 CSV가 없어 피크 오차, Rp, ΔRp, NRMSE 및 적분 Dose의 정량 검증은 하지 않았다. BActive 출력 명령은 포함되어 있으나 해당 그래프는 제출되지 않았다. S0-B 문헌 재현과는 별개이다. 기존 SIM-000의 2 nm 선정 결론을 변경하지 않는다.

원본 수치 자료와 실행 로그는 미제공. 사용자 제공 Workbench 및 BTotal 이미지가 함께 보관되어 있다.
