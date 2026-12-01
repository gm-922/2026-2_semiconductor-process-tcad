#==================================================
# S0-A Grid Convergence
# Mesh 간격에 따른 이온주입 프로파일의 수렴성 검증
#==================================================

##----- Advanced Calibration -----
# 보정된 공정 물리 모델 적용

AdvancedCalibration


##----- Mesh & Silicon Region -----
# 깊이 방향 Mesh 간격 및 Si 기판 영역 설정
# Depth: 0 ~ 4.0 um
# Grid Spacing: Workbench 변수 grid_nm에 따라 설정
# 2.5 ~ 4.0 um 구간에서 Mesh 간격을 점진적으로 확대

line x location= 0    spacing= @grid_nm@<nm> tag= top
line x location= 2.5  spacing= @grid_nm@<nm>
line x location= 4.0  spacing= 0.02 tag= bottom


# 수평 방향 Mesh를 최소화하여 사실상 1차원 깊이 분포 분석
# Lateral Width: 0.2 um

line y location= -0.1 spacing= 0.1 tag= left
line y location= 0.1  spacing= 0.1 tag= right

region Silicon xlo= top xhi= bottom ylo= left yhi= right


##----- Substrate Initialization -----
# Boron 기반 P-type Si 기판 초기화
# Background Concentration: 5E15 cm-3

init concentration= 5E15 field= Boron slice.angle= 180 !DelayFullD


##----- Single Energy Ion Implantation -----
# Mesh 간격별 농도 분포 비교를 위한 단일 에너지 이온주입
# Energy: Workbench 변수 energy_keV에 따라 설정
# Dose: 1E12 cm-2 (고정)
# Tilt: 7 deg / Rotation: 22 deg

implant Boron \
    dose= 1.0000E+12<cm-2> \
    energy= @energy_keV@<keV> \
    tilt= 7<degree> \
    rotation= 22<degree>


##----- Total Boron Profile Extraction -----
# 열처리 이전(As-implanted)의 전체 Boron 농도 추출
# Mesh 간격별 전체 도핑 농도 분포의 수렴성 비교
# y=0 위치에서 깊이 방향 농도 프로파일 저장

SetPlxList { BTotal }
WritePlx n@node@_S0A_BTotal.plx y=0 Silicon


##----- Active Boron Profile Extraction -----
# 열처리 이전의 전기적으로 활성화된 Boron 농도 추출
# Mesh 간격별 활성 도펀트 농도 분포 비교

SetPlxList { BActive }
WritePlx n@node@_S0A_BActive.plx y=0 Silicon

##----- Structure Output -----
# 이온주입 직후의 시뮬레이션 구조 및 도핑 분포 저장
# Workbench Node별 TDR 파일 생성

struct tdr= n@node@_S0A_asimpl

exit
