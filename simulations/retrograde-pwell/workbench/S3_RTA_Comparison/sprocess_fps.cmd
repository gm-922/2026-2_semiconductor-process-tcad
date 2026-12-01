#header
#endheader

#==================================================
# S3 / S4a : RTA Comparison
# 다중 에너지 이온주입 이후 RTA 수행 방식에 따른
# 도핑 프로파일 및 활성 도펀트 농도 비교
#
# Implantation Steps: N = 3, 4, 5
# Case 0: As-implanted (No RTA)
# Case 1: A (RTA after each implant)
# Case 2: B (Single final RTA)
# Case 3: C (Same total annealing time as Case A)
#==================================================

##----- Advanced Calibration -----
# 보정된 공정 물리 모델 적용

AdvancedCalibration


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
# N: 다중 에너지 이온주입 횟수
# Case: RTA 수행 방식

set N @N_implant@
set Case @RTA_case@

##----- Implantation Recipe -----
# 주입 횟수(N=3, 4, 5)별 Energy 및 Dose 조합 정의
# Total Dose: 약 1E13 cm-2
# 동일 N에서 모든 RTA Case의 주입 조건을 동일하게 유지
# Energy Unit: keV
# Dose Unit: cm-2

if {$N == 3} {

    set energies {700 500 200}
    set doses {2.4277E12 4.1078E12 3.4645E12}

} elseif {$N == 4} {

    set energies {700 500 300 200}
    set doses {2.2597E12 3.0677E12 2.2235E12 2.4491E12}

} elseif {$N == 5} {

    set energies {750 600 450 300 200}
    set doses {2.0193E12 1.6066E12 2.78E12 8.7439E11 2.7197E12}

} else {

	# 정의되지 않은 주입 횟수 입력 시 오류 발생

    error "Invalid N_implant"

}


##----- Multiple Energy Ion Implantation -----
# 주입 횟수에 따른 Energy 및 Dose 순차 호출
# 높은 Energy에서 낮은 Energy 순서로 이온주입
# Tilt: 7 deg / Rotation: 22 deg

foreach E $energies D $doses {

    implant Boron dose= ${D}<cm-2> energy= ${E}<keV> tilt= 7<degree> rotation= 22<degree>


    ##----- Case A: RTA after Each Implant -----
    # 매회 이온주입 직후 RTA 수행
    # Annealing Temperature: 1000 C
    # Annealing Time per Step: 10 s
    # Total Annealing Time: N x 10 s

    if {$Case == 1} {

        diffuse temperature= 1000<C> time= 10<s>

    }
}

##----- Final Annealing -----
# 전체 다중 에너지 이온주입 완료 후 RTA 수행
# Case에 따라 최종 열처리 시간 설정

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
# Total Annealing Time: N x 10 s

} elseif {$Case == 3} {

    set anneal_time [expr {$N * 10}]

    diffuse temperature= 1000<C> time= ${anneal_time}<s>

}

# Case 0은 모든 열처리 조건을 건너뛰고
# As-implanted 상태를 유지

##----- Total Boron Profile Extraction -----
# 각 RTA Case의 전체 Boron 농도 프로파일 추출
# y=0 위치에서 깊이 방향 농도 분포 저장
# 주입 횟수 및 RTA Case별 PLX 파일 생성

SetPlxList { BTotal }
WritePlx n@node@_N@N_implant@_Case@RTA_case@_BTotal.plx y=0 Silicon


##----- Active Boron Profile Extraction -----
# 각 RTA Case의 전기적으로 활성화된 Boron 농도 추출
# 열처리 방식에 따른 활성 도펀트 농도 분포 비교

SetPlxList { BActive }
WritePlx n@node@_N@N_implant@_Case@RTA_case@_BActive.plx y=0 Silicon


##----- Structure Output -----
# 주입 횟수 및 RTA Case별 최종 구조 저장
# Workbench Node별 TDR 파일 생성

struct tdr= n@node@_N@N_implant@_Case@RTA_case@

exit
