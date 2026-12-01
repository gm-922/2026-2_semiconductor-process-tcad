#header
#endheader

#==================================================
# S0-B Reference Model Validation
# Hsu et al. (2002), Sample 2
# 참고문헌의 다중 에너지 이온주입 및 열처리 조건 재현
#==================================================

##----- Advanced Calibration -----
# 보정된 공정 물리 모델 적용

AdvancedCalibration


##----- Mesh & Silicon Region -----
# 깊이 방향 Mesh 간격 및 Si 기판 영역 설정
# Depth: 0 ~ 4.0 um
# Grid Spacing: Workbench 변수 grid_nm에 따라 설정
# 깊은 영역에서는 Mesh 간격을 확대하여 계산 효율 확보

line x location= 0    spacing= @grid_nm@<nm> tag= top
line x location= 2.5  spacing= @grid_nm@<nm>
line x location= 4.0  spacing= 0.02 tag= bottom

# 수평 방향 Mesh를 최소화하여 깊이 방향 농도 분포 분석
# Lateral Width: 0.2 um

line y location= -0.1 spacing= 0.1 tag= left
line y location= 0.1  spacing= 0.1 tag= right

region Silicon xlo= top xhi= bottom ylo= left yhi= right


##----- Substrate Initialization -----
# Boron 기반 P-type Si 기판 초기화
# Background Concentration: 5E15 cm-3

init concentration= 5E15 field= Boron slice.angle= 180 !DelayFullD


##----- Multiple Energy Ion Implantation -----
# Hsu et al. (2002)의 Sample 2 재현을 위한 다중 에너지 이온주입
# Implantation Steps: 5
# Total Dose: 8.3E13 cm-2
# Energy Sequence: 1500 -> 800 -> 180 -> 100 -> 15 keV
# Tilt: 7 deg / Rotation: 22 deg

implant Boron dose= 3E13<cm-2> energy= 1500<keV> tilt= 7<degree> rotation= 22<degree>

implant Boron dose= 3E13<cm-2> energy= 800<keV> tilt= 7<degree> rotation= 22<degree>

implant Boron dose= 1E13<cm-2> energy= 180<keV> tilt= 7<degree> rotation= 22<degree>

implant Boron dose= 7E12<cm-2> energy= 100<keV> tilt= 7<degree> rotation= 22<degree>

implant Boron dose= 6E12<cm-2> energy= 15<keV> tilt= 7<degree> rotation= 22<degree>


##----- Furnace Annealing -----
# 전체 이온주입 완료 후 열처리 수행
# Boron 확산 및 전기적 활성화 반영
# Annealing Temperature: 950 C
# Annealing Time: 30 min

diffuse temperature= 950<C> time= 30<min>


##----- Total Boron Profile Extraction -----
# 열처리 이후의 전체 Boron 농도 프로파일 추출
# y=0 위치에서 깊이 방향 농도 분포 저장
# 참고문헌의 도핑 프로파일과 비교하기 위한 데이터 확보

SetPlxList { BTotal }
WritePlx n@node@_S0B_BTotal.plx y=0 Silicon


##----- Active Boron Profile Extraction -----
# 열처리 이후 전기적으로 활성화된 Boron 농도 추출
# 전체 Boron 농도와 활성 Boron 농도 분포 비교

SetPlxList { BActive }
WritePlx n@node@_S0B_BActive.plx y=0 Silicon


##----- Structure Output -----
# 다중 이온주입 및 열처리 이후의 최종 구조 저장
# Workbench Node별 TDR 파일 생성

struct tdr= n@node@_S0B

exit
