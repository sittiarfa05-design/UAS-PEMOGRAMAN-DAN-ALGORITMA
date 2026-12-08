
package main

import "fmt"

const ukuran = 4

var papan [ukuran][ukuran]string

// Menampilkan papan permainan
func tampilkanPapan() {
    fmt.Println("\n=== TIC TAC TOE 4x4 ===")

    for i := 0; i < ukuran; i++ {
        for j := 0; j < ukuran; j++ {
            if papan[i][j] == "" {
                fmt.Print(" . ")
            } else {
                fmt.Print(" ", papan[i][j], " ")
            }
        }
        fmt.Println()
    }
}

// Memeriksa apakah pemain menang
func cekMenang(simbol string) bool {
    arah := [][2]int{
        {0, 1},  // Horizontal
        {1, 0},  // Vertikal
        {1, 1},  // Diagonal kanan
        {1, -1}, // Diagonal kiri
    }

    for i := 0; i < ukuran; i++ {
        for j := 0; j < ukuran; j++ {

            if papan[i][j] != simbol {
                continue
            }

            for _, a := range arah {
                jumlah := 1

                for k := 1; k < 4; k++ {
                    baris := i + a[0]*k
                    kolom := j + a[1]*k

                    if baris < 0 || baris >= ukuran ||
                        kolom < 0 || kolom >= ukuran {
                        break
                    }

                    if papan[baris][kolom] == simbol {
                        jumlah++
                    } else {
                        break
                    }
                }

                if jumlah == 4 {
                    return true
                }
            }
        }
    }

    return false
}

// Memeriksa apakah papan penuh
func papanPenuh() bool {
    for i := 0; i < ukuran; i++ {
        for j := 0; j < ukuran; j++ {
            if papan[i][j] == "" {
                return false
            }
        }
    }
    return true
}

// Program utama
func main() {
    pemain := "X"

    for {
        tampilkanPapan()

        var baris, kolom int

        fmt.Printf("\nGiliran pemain %s\n", pemain)
        fmt.Print("Masukkan baris (1-4): ")
        fmt.Scan(&baris)

        fmt.Print("Masukkan kolom (1-4): ")
        fmt.Scan(&kolom)

        // Memeriksa posisi
        if baris < 1 || baris > ukuran ||
            kolom < 1 || kolom > ukuran {
            fmt.Println("Posisi tidak valid!")
            continue
        }

        // Memeriksa kotak kosong
        if papan[baris-1][kolom-1] != "" {
            fmt.Println("Kotak sudah terisi!")
            continue
        }

        papan[baris-1][kolom-1] = pemain

        // Memeriksa kemenangan
        if cekMenang(pemain) {
            tampilkanPapan()
            fmt.Printf("\nPemain %s MENANG!\n", pemain)
            break
        }

        // Memeriksa seri
        if papanPenuh() {
            tampilkanPapan()
            fmt.Println("\nPermainan SERI!")
            break
        }

        // Mengganti pemain
        if pemain == "X" {
            pemain = "O"
        } else {
            pemain = "X"
        }
    }
}
