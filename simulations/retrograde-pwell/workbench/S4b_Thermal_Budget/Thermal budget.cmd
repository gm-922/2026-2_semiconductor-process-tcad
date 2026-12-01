#header
#endheader

#==================================================
# S4b : Thermal Budget Analysis
# 열처리 조건에 따른 도핑 프로파일 변화 분석
#
# Implantation Steps: N = 1, 4, 5
# Case 0: As-implanted
# Case 1: Final RTA
# Case 2: T2 (950C, 30min)
# Case 3: T3 (1000C, 60min)
# Case 4: T4 (1000C, 360min)
# Case 5: Furnace after every implant
# Case 6: RTA after every implant
#==================================================

##----- Advanced Calibration -----
# 보정된 공정 물리 모델 적용

AdvancedCalibration

##----- Mesh & Silicon Region -----
# 깊이 방향 Mesh 간격 및 Si 기판 영역 설정
# Depth: 0 ~ 4.0 um

line x location= 0    spacing= @grid_nm@<nm> tag= top
line x location= 2.5  spacing= @grid_nm@<nm>
line x location= 4.0  spacing= 0.02 tag= bottom

line y location= -0.1 spacing= 0.1 tag= left
line y location= 0.1  spacing= 0.1 tag= right

region Silicon xlo= top xhi= bottom ylo= left yhi= right

##----- Substrate Initialization -----
# P-type Si 기판 초기화
# Background Concentration: 5E15 cm-3

init concentration= 5E15 field= Boron slice.angle= 180 !DelayFullD


##----- Workbench Parameters -----
# 주입 횟수 및 열처리 조건 변수 호출

set N @N_implant@
set Case @Anneal_case@


##----- Case Validation -----
# 정의되지 않은 열처리 Case 입력 방지

if {$Case < 0 || $Case > 6} {
    error "Invalid Anneal_case"
}

##----- Implantation Recipe -----
# 주입 횟수(N=1, 4, 5)별 Energy 및 Dose 조합 정의
# Total Dose: 약 1E13 cm-2

if {$N == 1} {

    set energies {400}
    set doses {1E13}

} elseif {$N == 4} {

    set energies {700 500 300 200}
    set doses {2.2597E12 3.0677E12 2.2235E12 2.4491E12}

} elseif {$N == 5} {

    set energies {750 600 450 300 200}
    set doses {2.0193E12 1.6066E12 2.78E12 8.7439E11 2.7197E12}

} else {

    error "Invalid N_implant"

}


##----- Sequential Ion Implantation -----
# Energy 및 Dose 조합에 따른 순차적 이온주입
# Tilt: 7 deg / Rotation: 22 deg

foreach E $energies D $doses {

    implant Boron dose= ${D}<cm-2> energy= ${E}<keV> tilt= 7<degree> rotation= 22<degree>

 ## Case 5: Furnace after Each Implant
    # 매회 주입 직후 Furnace 열처리 수행

    if {$Case == 5} {

        diffuse temperature= 950<C> time= 30<min>

 ## Case 6: RTA after Each Implant
    # 매회 주입 직후 RTA 수행

    } elseif {$Case == 6} {

        diffuse temperature= 1000<C> time= 10<s>

    }
}

##----- Final Annealing -----
# 전체 이온주입 완료 후 Case별 열처리 수행

## Case 1: Final RTA
# 최종 RTA (1000C, 10s)

if {$Case == 1} {

    diffuse temperature= 1000<C> time= 10<s>

## Case 2: T2
# Furnace 열처리 (950C, 30min)

} elseif {$Case == 2} {

    diffuse temperature= 950<C> time= 30<min>

## Case 3: T3
# Furnace 열처리 (1000C, 60min)

} elseif {$Case == 3} {

    diffuse temperature= 1000<C> time= 60<min>

## Case 4: T4
# 장시간 Furnace 열처리 (1000C, 360min)

} elseif {$Case == 4} {

    diffuse temperature= 1000<C> time= 360<min>

}

# Case 0: 열처리 없이 As-implanted 상태 유지


##----- Total Boron Profile Extraction -----
# 열처리 조건별 전체 Boron 농도 프로파일 추출

SetPlxList { BTotal }
WritePlx n@node@_N@N_implant@_Case@Anneal_case@_BTotal.plx y=0 Silicon

##----- Active Boron Profile Extraction -----
# 열처리 조건별 활성 Boron 농도 프로파일 추출

SetPlxList { BActive }
WritePlx n@node@_N@N_implant@_Case@Anneal_case@_BActive.plx y=0 Silicon

##----- Structure Output -----
# 최종 시뮬레이션 구조 및 도핑 분포 저장

struct tdr= n@node@_N@N_implant@_Case@Anneal_case@

exit
