$begin 'Profile'
	$begin 'ProfileGroup'
		MajorVer=2022
		MinorVer=2
		Name='Solution Process'
		$begin 'StartInfo'
			I(1, 'Start Time', '12/13/2026 10:26:22')
			I(1, 'Host', 'LAPTOP-6KJ09JPH')
			I(1, 'Processor', '20')
			I(1, 'OS', 'NT 10.0')
			I(1, 'Product', 'HFSS Version 2022.2.0')
		$end 'StartInfo'
		$begin 'TotalInfo'
			I(1, 'Elapsed Time', '00:00:41')
			I(1, 'ComEngine Memory', '101 M')
		$end 'TotalInfo'
		GroupOptions=8
		TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Executing from D:\\\\Program Files\\\\AnsysEM\\\\v222\\\\Win64\\\\HFSSCOMENGINE.exe\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'HPC\', \'Enabled\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'Allow off core\', \'True\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'HPC settings\', \'Auto\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Machines:\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'LAPTOP-6KJ09JPH [15.6 GB]: RAM Limit: 90.000000%, 4 cores, Free Disk Space: 86.8 GB\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'Solution Basis Order\', \'1\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
		ProfileItem('Design Validation', 0, 0, 0, 0, 0, 'I(1, 0, \'Elapsed time : 00:00:00 , HFSS ComEngine Memory : 97.8 M\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Perform full validations with standard port validations\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Initial Meshing'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:26:22')
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(1, 'Elapsed Time', '00:00:01')
			$end 'TotalInfo'
			GroupOptions=4
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			ProfileItem('Mesh Phi', 0, 0, 0, 0, 31808, 'I(1, 2, \'Tetrahedra\', 26, false)', true, true)
			ProfileItem('Mesh Post', 0, 0, 0, 0, 32352, 'I(1, 2, \'Tetrahedra\', 26, false)', true, true)
			ProfileItem('Mesh Refinement', 0, 0, 0, 0, 0, 'I(1, 0, \'Lambda Based\')', false, true)
			ProfileItem('Mesh (lambda based)', 0, 0, 0, 0, 29724, 'I(1, 2, \'Tetrahedra\', 473, false)', true, true)
			ProfileItem('Simulation Setup', 0, 0, 0, 0, 35688, 'I(2, 1, \'Disk\', \'0 Bytes\', 0, \'\')', true, true)
			ProfileItem('Port Adaptation', 0, 0, 0, 0, 46464, 'I(2, 1, \'Disk\', \'122 KB\', 2, \'Tetrahedra\', 473, false)', true, true)
			ProfileItem('Mesh (port based)', 0, 0, 0, 0, 30192, 'I(1, 2, \'Tetrahedra\', 817, false)', true, true)
		$end 'ProfileGroup'
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Adaptive Meshing'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:26:23')
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(1, 'Elapsed Time', '00:00:05')
			$end 'TotalInfo'
			GroupOptions=4
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			$begin 'ProfileGroup'
				MajorVer=2022
				MinorVer=2
				Name='Adaptive Pass 1'
				$begin 'StartInfo'
					I(0, 'Frequency:  10GHz')
					I(1, 'Time', '12/13/2026 10:26:23')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:02')
				$end 'TotalInfo'
				GroupOptions=0
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('Simulation Setup ', 0, 0, 0, 0, 38252, 'I(2, 1, \'Disk\', \'4.12 KB\', 2, \'Tetrahedra\', 817, false)', true, true)
				ProfileItem('Matrix Assembly', 0, 0, 0, 0, 46612, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 817, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
				ProfileItem('Solver DRS4', 0, 0, 0, 0, 51444, 'I(3, 1, \'Disk\', \'1.53 KB\', 2, \'Matrix size\', 3865, false, 3, \'Matrix bandwidth\', 15.5601, \'%5.1f\')', true, true)
				ProfileItem('Field Recovery', 0, 0, 0, 0, 51444, 'I(2, 1, \'Disk\', \'682 KB\', 2, \'Excitations\', 3, false)', true, true)
				ProfileItem('Data Transfer', 0, 0, 0, 0, 101964, 'I(1, 0, \'Adaptive Pass 1\')', true, true)
			$end 'ProfileGroup'
			ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
			$begin 'ProfileGroup'
				MajorVer=2022
				MinorVer=2
				Name='Adaptive Pass 2'
				$begin 'StartInfo'
					I(0, 'Frequency:  10GHz')
					I(1, 'Time', '12/13/2026 10:26:25')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:02')
				$end 'TotalInfo'
				GroupOptions=0
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem('Mesh (volume, adaptive)', 0, 0, 0, 0, 30844, 'I(1, 2, \'Tetrahedra\', 995, false)', true, true)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('Simulation Setup ', 0, 0, 0, 0, 38860, 'I(2, 1, \'Disk\', \'3.36 KB\', 2, \'Tetrahedra\', 995, false)', true, true)
				ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48120, 'I(5, 1, \'Disk\', \'4 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
				ProfileItem('Solver DRS4', 0, 0, 0, 0, 53728, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
				ProfileItem('Field Recovery', 0, 0, 0, 0, 53728, 'I(2, 1, \'Disk\', \'520 KB\', 2, \'Excitations\', 3, false)', true, true)
				ProfileItem('Data Transfer', 0, 0, 0, 0, 102128, 'I(1, 0, \'Adaptive Pass 2\')', true, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 3, \'Max Mag. Delta S\', 0.0168543, \'%.5f\')', false, true)
			$end 'ProfileGroup'
			ProfileFootnote('I(1, 0, \'Adaptive Passes converged\')', 0)
		$end 'ProfileGroup'
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Frequency Sweep'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:26:28')
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(1, 'Elapsed Time', '00:00:35')
			$end 'TotalInfo'
			GroupOptions=4
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'HPC\', \'Enabled\')', false, true)
			$begin 'ProfileGroup'
				MajorVer=2022
				MinorVer=2
				Name='Solution - Sweep1'
				$begin 'StartInfo'
					I(0, 'Discrete HFSS Frequency Sweep, Solving Distributed - up to 4 frequencies in parallel')
					I(1, 'Time', '12/13/2026 10:26:28')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:34')
				$end 'TotalInfo'
				GroupOptions=4
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'From 8.2GHz to 12.4GHz, 43 Frequencies\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Frequency: 10GHz has already been solved\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Solving with MPI (Intel MPI)\')', false, true)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 12.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 38316, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 46544, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49560, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49560, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 12.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 40628, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 46092, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49312, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49312, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 12.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 41996, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47260, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49480, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49480, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 12.1GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42496, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47740, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50052, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50052, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 12GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42364, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47548, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49884, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49884, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42356, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47616, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49936, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49936, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.8GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42588, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48092, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50148, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50148, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.7GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42356, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47512, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49824, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49824, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.6GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42432, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47616, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49928, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49928, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42420, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47512, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49808, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49808, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42752, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48280, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50356, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50356, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42348, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47740, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49936, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49936, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42476, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47900, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50136, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50136, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11.1GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42396, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47800, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49944, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49944, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 11GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42460, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47688, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49916, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49916, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42676, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48108, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50372, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50372, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.8GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42372, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47692, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49920, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49920, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.7GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42664, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48176, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50296, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50296, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.6GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42456, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47784, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49936, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49936, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42600, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48176, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50236, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50236, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42752, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48244, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50256, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50256, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42700, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48232, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50424, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50424, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42604, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48108, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50212, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50212, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 10.1GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42604, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47920, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50212, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50212, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42764, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48340, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50480, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50480, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.8GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42360, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47536, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49836, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49836, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.7GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42684, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48164, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50268, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50268, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.6GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42368, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47772, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49892, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49892, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42688, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48140, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50300, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50300, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42308, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47520, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49756, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49756, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42464, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48036, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50036, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50036, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42612, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48196, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50192, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50192, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9.1GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42344, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47860, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49784, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49784, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42276, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47636, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49840, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49840, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42640, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48064, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50272, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50272, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.8GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42720, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48184, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50256, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50256, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.7GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 38096, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 45892, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49132, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49132, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.6GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 41884, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47312, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49368, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49368, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42372, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47628, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49896, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49896, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42580, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48340, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50084, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50084, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42396, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 47640, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 49940, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 49940, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 8.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:04')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 42632, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 48168, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 995, false, 2, \'P1 triangles\', 98, false, 2, \'P2 triangles\', 98, false, 2, \'P3 triangles\', 96, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 50592, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 4859, false, 3, \'Matrix bandwidth\', 16.2026, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 50592, 'I(2, 1, \'Disk\', \'742 KB\', 2, \'Excitations\', 3, false)', true, true)
				$end 'ProfileGroup'
				ProfileItem('Data Transfer', 0, 0, 0, 0, 102868, 'I(1, 0, \'Discrete frequency sweep\')', true, true)
				ProfileFootnote('I(1, 0, \'HFSS: Distributed Discrete sweep\')', 0)
			$end 'ProfileGroup'
		$end 'ProfileGroup'
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Simulation Summary'
			$begin 'StartInfo'
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(0, ' ')
			$end 'TotalInfo'
			GroupOptions=0
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			ProfileItem('Design Validation', 0, 0, 0, 0, 0, 'I(2, 1, \'Elapsed Time\', \'00:00:00\', 1, \'Total Memory\', \'97.8 MB\')', false, true)
			ProfileItem('Initial Meshing', 0, 0, 0, 0, 0, 'I(2, 1, \'Elapsed Time\', \'00:00:01\', 1, \'Total Memory\', \'45.4 MB\')', false, true)
			ProfileItem('Adaptive Meshing', 0, 0, 0, 0, 0, 'I(5, 1, \'Elapsed Time\', \'00:00:05\', 1, \'Average memory/process\', \'52.5 MB\', 1, \'Max memory/process\', \'52.5 MB\', 2, \'Total number of processes\', 1, false, 2, \'Total number of cores\', 4, false)', false, true)
			ProfileItem('Frequency Sweep', 0, 0, 0, 0, 0, 'I(5, 1, \'Elapsed Time\', \'00:00:35\', 1, \'Average memory/process\', \'49.3 MB\', 1, \'Max memory/process\', \'49.4 MB\', 2, \'Total number of processes\', 4, false, 2, \'Total number of cores\', 4, false)', false, true)
			ProfileFootnote('I(3, 2, \'Max solved tets\', 995, false, 2, \'Max matrix size\', 4859, false, 1, \'Matrix bandwidth\', \'16.2\')', 0)
		$end 'ProfileGroup'
		ProfileFootnote('I(2, 1, \'Stop Time\', \'12/13/2026 10:27:03\', 1, \'Status\', \'Normal Completion\')', 0)
	$end 'ProfileGroup'
$end 'Profile'
