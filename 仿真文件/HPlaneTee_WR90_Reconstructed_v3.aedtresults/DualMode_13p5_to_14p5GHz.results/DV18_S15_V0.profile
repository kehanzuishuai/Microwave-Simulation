$begin 'Profile'
	$begin 'ProfileGroup'
		MajorVer=2022
		MinorVer=2
		Name='Solution Process'
		$begin 'StartInfo'
			I(1, 'Start Time', '12/13/2026 10:28:02')
			I(1, 'Host', 'LAPTOP-6KJ09JPH')
			I(1, 'Processor', '20')
			I(1, 'OS', 'NT 10.0')
			I(1, 'Product', 'HFSS Version 2022.2.0')
		$end 'StartInfo'
		$begin 'TotalInfo'
			I(1, 'Elapsed Time', '00:00:16')
			I(1, 'ComEngine Memory', '102 M')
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
		ProfileItem('Design Validation', 0, 0, 0, 0, 0, 'I(1, 0, \'Elapsed time : 00:00:00 , HFSS ComEngine Memory : 98.3 M\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Perform full validations with standard port validations\')', false, true)
		ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Initial Meshing'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:28:02')
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(1, 'Elapsed Time', '00:00:01')
			$end 'TotalInfo'
			GroupOptions=4
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			ProfileItem('Mesh Phi', 0, 0, 0, 0, 31860, 'I(1, 2, \'Tetrahedra\', 26, false)', true, true)
			ProfileItem('Mesh Post', 0, 0, 0, 0, 32404, 'I(1, 2, \'Tetrahedra\', 26, false)', true, true)
			ProfileItem('Mesh Refinement', 0, 0, 0, 0, 0, 'I(1, 0, \'Lambda Based\')', false, true)
			ProfileItem('Mesh (lambda based)', 0, 0, 0, 0, 31644, 'I(1, 2, \'Tetrahedra\', 1348, false)', true, true)
			ProfileItem('Simulation Setup', 0, 0, 0, 0, 38000, 'I(2, 1, \'Disk\', \'0 Bytes\', 0, \'\')', true, true)
			ProfileItem('Port Adaptation', 0, 0, 0, 0, 50180, 'I(2, 1, \'Disk\', \'230 KB\', 2, \'Tetrahedra\', 1348, false)', true, true)
			ProfileItem('Mesh (port based)', 0, 0, 0, 0, 31568, 'I(1, 2, \'Tetrahedra\', 1737, false)', true, true)
		$end 'ProfileGroup'
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Adaptive Meshing'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:28:04')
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
					I(0, 'Frequency:  14GHz')
					I(1, 'Time', '12/13/2026 10:28:04')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:02')
				$end 'TotalInfo'
				GroupOptions=0
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('Simulation Setup ', 0, 0, 0, 0, 40348, 'I(2, 1, \'Disk\', \'3.74 KB\', 2, \'Tetrahedra\', 1737, false)', true, true)
				ProfileItem('Matrix Assembly', 0, 0, 0, 0, 52864, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 1737, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
				ProfileItem('Solver DRS4', 0, 0, 0, 0, 62436, 'I(3, 1, \'Disk\', \'1.54 KB\', 2, \'Matrix size\', 8844, false, 3, \'Matrix bandwidth\', 17.1153, \'%5.1f\')', true, true)
				ProfileItem('Field Recovery', 0, 0, 0, 0, 62436, 'I(2, 1, \'Disk\', \'1.43 MB\', 2, \'Excitations\', 6, false)', true, true)
				ProfileItem('Data Transfer', 0, 0, 0, 0, 102424, 'I(1, 0, \'Adaptive Pass 1\')', true, true)
			$end 'ProfileGroup'
			ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
			$begin 'ProfileGroup'
				MajorVer=2022
				MinorVer=2
				Name='Adaptive Pass 2'
				$begin 'StartInfo'
					I(0, 'Frequency:  14GHz')
					I(1, 'Time', '12/13/2026 10:28:06')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:02')
				$end 'TotalInfo'
				GroupOptions=0
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem('Mesh (volume, adaptive)', 0, 0, 0, 0, 32656, 'I(1, 2, \'Tetrahedra\', 2265, false)', true, true)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('Simulation Setup ', 0, 0, 0, 0, 41048, 'I(2, 1, \'Disk\', \'3.74 KB\', 2, \'Tetrahedra\', 2265, false)', true, true)
				ProfileItem('Matrix Assembly', 0, 0, 0, 0, 56228, 'I(5, 1, \'Disk\', \'17 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
				ProfileItem('Solver DRS4', 0, 0, 0, 0, 69452, 'I(3, 1, \'Disk\', \'2 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
				ProfileItem('Field Recovery', 0, 0, 0, 0, 69452, 'I(2, 1, \'Disk\', \'1.17 MB\', 2, \'Excitations\', 6, false)', true, true)
				ProfileItem('Data Transfer', 0, 0, 0, 0, 102584, 'I(1, 0, \'Adaptive Pass 2\')', true, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 3, \'Max Mag. Delta S\', 0.0136446, \'%.5f\')', false, true)
			$end 'ProfileGroup'
			ProfileFootnote('I(1, 0, \'Adaptive Passes converged\')', 0)
		$end 'ProfileGroup'
		$begin 'ProfileGroup'
			MajorVer=2022
			MinorVer=2
			Name='Frequency Sweep'
			$begin 'StartInfo'
				I(1, 'Time', '12/13/2026 10:28:09')
			$end 'StartInfo'
			$begin 'TotalInfo'
				I(1, 'Elapsed Time', '00:00:09')
			$end 'TotalInfo'
			GroupOptions=4
			TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
			ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 1, \'HPC\', \'Enabled\')', false, true)
			$begin 'ProfileGroup'
				MajorVer=2022
				MinorVer=2
				Name='Solution - Sweep14'
				$begin 'StartInfo'
					I(0, 'Discrete HFSS Frequency Sweep, Solving Distributed - up to 4 frequencies in parallel')
					I(1, 'Time', '12/13/2026 10:28:09')
				$end 'StartInfo'
				$begin 'TotalInfo'
					I(1, 'Elapsed Time', '00:00:08')
				$end 'TotalInfo'
				GroupOptions=4
				TaskDataOptions('CPU Time'=8, Memory=8, 'Real Time'=8)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'From 13.5GHz to 14.5GHz, 11 Frequencies\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Frequency: 14GHz has already been solved\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				ProfileItem('', 0, 0, 0, 0, 0, 'I(1, 0, \'Solving with MPI (Intel MPI)\')', false, true)
				ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 14.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 41240, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 50284, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65196, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65196, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 14.4GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 43640, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 50104, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 64788, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 64788, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 14.3GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 44560, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 50836, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 64708, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 64708, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 14.2GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45376, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 51760, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65584, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65584, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 14.1GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45440, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 51504, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65500, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65500, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 13.9GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45360, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 51580, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65512, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65512, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 13.8GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45260, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 51616, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65644, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65644, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 13.7GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45608, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 51956, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 66040, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 66040, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 13.6GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem(' ', 0, 0, 0, 0, 0, 'I(1, 0, \'\')', false, true)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45620, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 52012, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65884, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65884, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				$begin 'ProfileGroup'
					MajorVer=2022
					MinorVer=2
					Name='Frequency - 13.5GHz'
					$begin 'StartInfo'
						I(0, 'LAPTOP-6KJ09JPH')
					$end 'StartInfo'
					$begin 'TotalInfo'
						I(0, 'Elapsed time : 00:00:02')
					$end 'TotalInfo'
					GroupOptions=0
					TaskDataOptions('CPU Time'=8, 'Real Time'=8)
					ProfileItem('Simulation Setup ', 0, 0, 0, 0, 45560, 'I(2, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false)', true, true)
					ProfileItem('Matrix Assembly', 0, 0, 0, 0, 52136, 'I(5, 1, \'Disk\', \'0 Bytes\', 2, \'Tetrahedra\', 2265, false, 2, \'P1 triangles\', 119, false, 2, \'P2 triangles\', 118, false, 2, \'P3 triangles\', 112, false)', true, true)
					ProfileItem('Solver DRS1', 0, 0, 0, 0, 65832, 'I(3, 1, \'Disk\', \'0 Bytes\', 2, \'Matrix size\', 12080, false, 3, \'Matrix bandwidth\', 18.1493, \'%5.1f\')', true, true)
					ProfileItem('Field Recovery', 0, 0, 0, 0, 65832, 'I(2, 1, \'Disk\', \'3.26 MB\', 2, \'Excitations\', 6, false)', true, true)
				$end 'ProfileGroup'
				ProfileItem('Data Transfer', 0, 0, 0, 0, 103208, 'I(1, 0, \'Discrete frequency sweep\')', true, true)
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
			ProfileItem('Design Validation', 0, 0, 0, 0, 0, 'I(2, 1, \'Elapsed Time\', \'00:00:00\', 1, \'Total Memory\', \'98.3 MB\')', false, true)
			ProfileItem('Initial Meshing', 0, 0, 0, 0, 0, 'I(2, 1, \'Elapsed Time\', \'00:00:01\', 1, \'Total Memory\', \'49 MB\')', false, true)
			ProfileItem('Adaptive Meshing', 0, 0, 0, 0, 0, 'I(5, 1, \'Elapsed Time\', \'00:00:05\', 1, \'Average memory/process\', \'67.8 MB\', 1, \'Max memory/process\', \'67.8 MB\', 2, \'Total number of processes\', 1, false, 2, \'Total number of cores\', 4, false)', false, true)
			ProfileItem('Frequency Sweep', 0, 0, 0, 0, 0, 'I(5, 1, \'Elapsed Time\', \'00:00:09\', 1, \'Average memory/process\', \'64.3 MB\', 1, \'Max memory/process\', \'64.5 MB\', 2, \'Total number of processes\', 4, false, 2, \'Total number of cores\', 4, false)', false, true)
			ProfileFootnote('I(3, 2, \'Max solved tets\', 2265, false, 2, \'Max matrix size\', 12080, false, 1, \'Matrix bandwidth\', \'18.1\')', 0)
		$end 'ProfileGroup'
		ProfileFootnote('I(2, 1, \'Stop Time\', \'12/13/2026 10:28:18\', 1, \'Status\', \'Normal Completion\')', 0)
	$end 'ProfileGroup'
$end 'Profile'
