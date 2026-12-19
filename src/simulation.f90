module simmod
implicit none
contains

    !! Defining the cross product:
    
    function cross(a,b)
        real, intent(in) :: a(3),b(3)
        real :: cross(3)
        cross(1)=a(2)*b(3)-a(3)*b(2)
        cross(2)=-a(1)*b(3)+a(3)*b(1)
        cross(3)=a(1)*b(2)-a(2)*b(1)
    end function cross


end module simmod
program simmain
use simmod
implicit none 
    real, dimension(3) :: b,e,v,a,x,f,r,param
    real :: t,dt,m,er,bz,vy,q,theta
    integer :: i,j,qn
    character(25) :: str 

    !! Reading inputs from file: 
    
    open(1,file='../run/input.dat',status='old')
    
    read(1,*)
    do j=1,3
        read(1,*) str
        str=str(3:25)
        str=trim(str)
        read(str,*) param(j)
    end do
    read(1,*) str
    str=str(3:25)
    str=trim(str)
    read(str,*) qn

    !! Assigning variables: 
    
    dt=5e-11
    m=param(3)
    er=param(2)
    bz=param(1)
    q=qn*1.6021766e-19
    
    !! Velocity: 
    vy=sqrt((2.0*1.92261e-12)/m)

    !! MAGNETIC ANALYZER 
    !! Variables: 
    
    t=0.0
    x=[1.5,0.0,0.0]
    v=[0.0,vy,0.0]
    b=[0.0,0.0,-bz]
    a=(q/m)*(cross(v,b))

    !! File for outputs: 
    open(2,file='../run/outputm.dat',status='old')
    write(2,*) t,x(1:2)
    
    !! Euler method of integration: 

    do i=1,15000
        t=t+dt
        v=v+a*dt
        x=x+v*dt
        a=(q/m)*(e+cross(v,b))
        !! Detection for collisions with walls and detector: 
        if (norm2(x)<1.5-0.05 .or. norm2(x)>1.5+0.05) then
            write(2,*) t,x(1:2)
            write(2,*) 0,0,0
            print*,'Collision in magnet! '
            exit
        else if (x(1)<0) then
            write(2,*) t,x(1:2)
            write(2,*) 1,1,1
            print*, 'Detection in magnet! '
            exit
        end if        
        if (mod(i,100)==0) then
            write(2,*) t,x(1:2)
            !print*, t,x(1:2)
        end if
    end do      
    
    !! ELECTROSTATIC ANALYZING 
    !! Variables:        
    t=0.0
    x=[0.0,1.2,0.0]
    v=[-vy,0.0,0.0]
    !! Polar coordinates: 
    r=x/norm2(x)
    theta=atan2(x(2),x(1))
    e=-er*r
    a=(q/m)*e

    !! File for outputs: 
    open(3,file='../run/outpute.dat',status='old')
    write(3,*) t,x(1:2)

    !! Euler method of integration: 
    
    do i=1,15000
        t=t+dt
        v=v+a*dt
        x=x+v*dt
        r=x/norm2(x)
        theta=atan2(x(2),x(1))
        e=-er*r
        a=(q/m)*e
        !! Detection for collisions with walls and detector: 
        if (norm2(x)<1.2-0.01 .or. norm2(x)>1.2+0.01) then
            write(3,*) t,x(1:2)
            write(3,*) 0,0,0
            print*,'Collision in electrostatic filter! '
            exit
        else if (theta>2.094395) then
            write(3,*) t,x(1:2)
            write(3,*) 1,1,1
            print*,'Detection in electrostatic filter! '
            exit
        end if
        if (mod(i,100)==0) then
            write(3,*) t,x(1:2)
            !print*, t,x(1:2)
        end if
    end do

    print*,'Run plot.py for visualization'

end program simmain