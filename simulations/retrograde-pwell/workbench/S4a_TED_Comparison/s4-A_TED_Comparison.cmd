#header
#endheader

#==================================================
# S4a : TED ON / OFF Comparison
# 과도 증진 확산(TED) 고려 여부에 따른 도핑 프로파일 비교
#
# Implantation Steps: N = 4
# Case 1: A (RTA after each implant)
# Case 2: B (Single final RTA)
# Case 3: C (Same total annealing time as Case A)
# TED 0: Fermi Diffusion Model
# TED 1: AdvancedCalibration Default Model
#==================================================

##----- Advanced Calibration -----
# 보정된 공정 물리 모델 적용

AdvancedCalibration

##----- TED Model Selection -----
# Workbench 변수 TED에 따른 도펀트 확산 모델 선택
# TED 0: Fermi 확산 모델 적용
# TED 1: AdvancedCalibration의 기본 확산 모델 유지
# 이온주입으로 발생한 점결함과 도펀트 확산의 연계 효과 비교

if {@TED@ == 0} {
    pdbSet Silicon Dopant DiffModel Fermi
}


##----- Mesh & Silicon Region -----
# 깊이 방향 Mesh 간격 및 Si 기판 영역 설정
# Depth: 0 ~ 4.0 um
# Grid Spacing: Workbench 변수 grid_nm에 따라 설정

line x location= 0    spacing= @grid_nm@<nm> tag= top
line x location= 2.5  spacing= @grid_nm@<nm>
line x location= 4.0  spacing= 0.02 tag= bottom

# 수평 방향 Mesh 설정
# Lateral Width: 0.2 um

line y location= -0.1 spacing= 0.1 tag= left
line y location= 0.1  spacing= 0.1 tag= right

region Silicon xlo= top xhi= bottom ylo= left yhi= right


##----- Substrate Initialization -----
# Boron 기반 P-type Si 기판 초기화
# Background Concentration: 5E15 cm-3

init concentration= 5E15 field= Boron slice.angle= 180 !DelayFullD


##----- Workbench Parameters -----
# Workbench에서 설정한 주입 횟수 및 RTA Case 호출
# N: 이온주입 횟수 (4회 고정 조건)
# Case: RTA 수행 방식

set N @N_implant@
set Case @RTA_case@


##----- Implantation Recipe -----
# 4회 다중 에너지 이온주입의 Energy 및 Dose 조합 정의
# Total Dose: 1E13 cm-2
# Energy Sequence: 700 -> 500 -> 300 -> 200 keV
# 모든 RTA Case 및 TED 조건에서 동일한 주입 조건 유지

set energies {700 500 300 200}
set doses {2.2597E12 3.0677E12 2.2235E12 2.4491E12}


##----- Multiple Energy Ion Implantation -----
# 높은 Energy에서 낮은 Energy 순서로 이온주입
# 각 Energy에 대응하는 개별 Dose 적용
# Tilt: 7 deg / Rotation: 22 deg

foreach E $energies D $doses {

    implant Boron dose= ${D}<cm-2> energy= ${E}<keV> tilt= 7<degree> rotation= 22<degree>


 ##----- Case A: RTA after Each Implant -----
    # 매회 이온주입 직후 RTA 수행
    # Annealing Temperature: 1000 C
    # Annealing Time per Step: 10 s
    # Total Annealing Time: 40 s

    if {$Case == 1} {

        diffuse temperature= 1000<C> time= 10<s>

    }
}

##----- Final Annealing -----
# 전체 다중 에너지 이온주입 완료 후 열처리 수행
# RTA Case에 따른 최종 열처리 시간 설정

##----- Case B: Single Final RTA -----
# 전체 이온주입 완료 후 RTA 1회 수행
# Annealing Temperature: 1000 C
# Total Annealing Time: 10 s

if {$Case == 2} {

    diffuse temperature= 1000<C> time= 10<s>

##----- Case C: Equal Total Annealing Time -----
# 전체 이온주입 완료 후 RTA 1회 수행
# Case A와 동일한 누적 열처리 시간 적용
# Annealing Temperature: 1000 C
# Total Annealing Time: N x 10 s (40 s)

} elseif {$Case == 3} {

    set anneal_time [expr {$N * 10}]

    diffuse temperature= 1000<C> time= ${anneal_time}<s>

}

##----- Total Boron Profile Extraction -----
# RTA Case 및 TED 조건별 전체 Boron 농도 추출
# y=0 위치에서 깊이 방향 농도 프로파일 저장
# 확산 모델에 따른 전체 도펀트 재분포 비교

SetPlxList { BTotal }
WritePlx n@node@_N@N_implant@_Case@RTA_case@_TED@TED@_BTotal.plx y=0 Silicon


##----- Active Boron Profile Extraction -----
# RTA Case 및 TED 조건별 활성 Boron 농도 추출
# 확산 모델에 따른 활성 도펀트 농도 분포 비교

SetPlxList { BActive }
WritePlx n@node@_N@N_implant@_Case@RTA_case@_TED@TED@_BActive.plx y=0 Silicon


##----- Structure Output -----
# RTA Case 및 TED 조건별 최종 시뮬레이션 구조 저장
# Workbench Node별 TDR 파일 생성

struct tdr= n@node@_N@N_implant@_Case@RTA_case@_TED@TED@

exit
