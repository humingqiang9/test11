C This file contains a Fortran subroutine to calculate the dot product of two vectors.
      subroutine calculate_dot_product(vec_a, vec_b, n, result)
          implicit none
          integer, intent(in) :: n
          real, intent(in) :: vec_a(n), vec_b(n)
          real, intent(out) :: result
          integer :: i

          result = 0.0
          do i = 1, n
              result = result + vec_a(i) * vec_b(i)
          end do
      end subroutine calculate_dot_product