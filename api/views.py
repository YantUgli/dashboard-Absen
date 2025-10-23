from rest_framework import viewsets, status
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import AllowAny, IsAuthenticated
from rest_framework.response import Response
from rest_framework_simplejwt.tokens import RefreshToken
from django.contrib.auth.hashers import check_password
from Dashboard.models import Student, School, Attendance,AttendancePermission
from .serializers import StudentSerializer,AttendancePermissionSerializer, StudentLoginSerializer, SchoolSerializer, AttendanceSerializer
from django.utils import timezone
from drf_yasg.utils import swagger_auto_schema
from drf_yasg import openapi
import os
from datetime import datetime


UPLOAD_DIR = "images/" 

@swagger_auto_schema(
    method='get',
    operation_description="Check if user session is valid",
    responses={200: 'Session is valid'}
)
@api_view(['GET'])
@permission_classes([AllowAny])
def check_session(request):
    return Response({
        'status': 200,
        'message': 'Session is valid',
        'data': None
    })

class SchoolViewSet(viewsets.ReadOnlyModelViewSet):
    """
    ViewSet for viewing school data.
    """
    queryset = School.objects.all()
    serializer_class = SchoolSerializer
    permission_classes = [AllowAny]
    
    @swagger_auto_schema(
        operation_description="Get list of all schools",
        responses={200: SchoolSerializer(many=True)}
    )
    def list(self, request, *args, **kwargs):
        try:
            schools = self.get_queryset()
            serializer = self.get_serializer(schools, many=True)
            return Response({
                'status': 200,
                'data': serializer.data,
                'message': 'Data sekolah berhasil diambil'
            })
        except Exception as e:
            return Response({
                'status': 500,
                'message': str(e),
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

@swagger_auto_schema(
    method='post',
    operation_description="Login for students",
    request_body=StudentLoginSerializer,
    responses={
        200: openapi.Response('Login successful'),
        400: 'Invalid input',
        401: 'Invalid credentials',
        404: 'Student not found',
        500: 'Server error'
    }
)
@api_view(['POST'])
@permission_classes([AllowAny])
def upload_attendance_image(request):
    try:
        print("📥 Data yang diterima:", request.data)  # Debug data yang dikirim
        print("📂 File yang diterima:", request.FILES)  # Debug file yang diupload

        data = request.data
        photo_file = request.FILES.get('photo')

        if not photo_file:
            return Response({'message': 'Gambar tidak boleh kosong'}, status=status.HTTP_400_BAD_REQUEST)

          # 🔹 Cek apakah user_id ada dalam request
        student_id = data.get("user_id")
        if not student_id:
            print("❌ Student ID tidak ditemukan dalam request!")
            return Response({'message': 'User ID tidak ditemukan'}, status=status.HTTP_400_BAD_REQUEST)

        # 🔹 Ambil student dari database
        student = Student.objects.filter(id=student_id).first()
        if student is None:
            print(f"❌ Student dengan ID {student_id} tidak ditemukan di database!")
            return Response({'detail': 'User not found', 'code': 'user_not_found'}, status=status.HTTP_401_UNAUTHORIZED)

        print(f"✅ Student dengan ID {student_id} ditemukan di database!")

   # 🔹 Ambil sekolah_id dari student
        sekolah_id = student.sekolah_id
        if not sekolah_id:
            print(f"❌ Student dengan ID {student_id} tidak memiliki sekolah!")
            return Response({'message': 'Student tidak terdaftar di sekolah mana pun'}, status=status.HTTP_400_BAD_REQUEST)

        print(f"🏫 Sekolah ID: {sekolah_id}")
 # 🔹 Format tanggal agar sesuai dengan YYYY-MM-DD
        try:
            date_str = data["date"].split("T")[0] 
            formatted_date = datetime.strptime(date_str, "%Y-%m-%dT%H:%M:%S.%f").date()
        except ValueError:
            return Response(
                {'message': 'Format tanggal tidak valid. Gunakan format YYYY-MM-DD.'},
                status=status.HTTP_400_BAD_REQUEST
            )
 # 🔹 Pastikan direktori penyimpanan ada
        if not os.path.exists(UPLOAD_DIR):
            os.makedirs(UPLOAD_DIR)

        # 🔹 Simpan gambar di dalam folder images/
        image_path = os.path.join(UPLOAD_DIR, photo_file.name)
        with open(image_path, "wb") as img_file:
            for chunk in photo_file.chunks():
                img_file.write(chunk)

        # 🔹 Simpan ke database
        # attendance = Attendance.objects.create(
        #     # date=data["date"],
        #     # time=data["time"],
        #     # time=date_str,
        #     status=data["status"],
        #     absen_type=data["status"],
        #     location=data["location"],
        #     student_id=student_id,
        #     # sekolah_id=data["sekolah_id"],
        #     sekolah_id=sekolah_id,
        #     photo=image_path  # Simpan path gambar
        # )
        attendance = Attendance.objects.create(
    id="02a4380c42cb49f4a12df10f36668fb1",
    date="2025-02-19",
    time="07:53:41.880855",
    status="ALPA",
    absen_type="PULANG",
    location="Gerbang Sekolah",
    # photo="",  
            photo=image_path, # Simpan path gambar
    created_at="2025-02-20 07:53:41.880906",
    updated_at="2025-02-20 07:53:41.880927",
    sekolah_id="f0570eba467d4d0aa041cb420b4c0416",
    student_id="5c4e855ca9b441c7a3374929c5304f27"
)


        return Response({
            'status': 201,
            'message': 'Gambar berhasil diunggah',
            'data': AttendanceSerializer(attendance).data
        }, status=status.HTTP_201_CREATED)

    except Exception as e:
        print(f"❌ Terjadi kesalahan: {str(e)}")
        return Response({'status': 500, 'message': str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

# def student_login(request):
#     serializer = StudentLoginSerializer(data=request.data)
#     if not serializer.is_valid():
#         return Response({
#             'status': 400,
#             'message': 'Username, password, dan sekolah harus diisi',
#             'type': 'error'
#         }, status=status.HTTP_400_BAD_REQUEST)
#     # ... rest of the function

@api_view(['POST'])
@permission_classes([AllowAny])
def student_login(request):
    serializer = StudentLoginSerializer(data=request.data)

    # 🔹 Periksa apakah input valid
    if not serializer.is_valid():
        return Response({
            'status': 400,
            'message': 'Username, password, dan sekolah harus diisi',
            'type': 'error'
        }, status=status.HTTP_400_BAD_REQUEST)

    username = serializer.validated_data['username']
    password = serializer.validated_data['password']
    school_id = serializer.validated_data['school_id']

    try:
        # 🔹 Cek apakah student dengan username dan school_id ada
        student = Student.objects.get(username=username, sekolah_id=school_id)

        # 🔹 Cek password
        if not check_password(password, student.password):
            return Response({
                'status': 401,
                'message': 'Password salah',
                'type': 'error'
            }, status=status.HTTP_401_UNAUTHORIZED)

        # 🔹 Jika login berhasil, kirimkan token JWT
        refresh = RefreshToken.for_user(student)
        return Response({
            'status': 200,
            'message': 'Login berhasil',
            'user': {
                'id': student.id,
                'nama_lengkap': student.nama_lengkap,
                'email': student.email,
                'sekolah': student.sekolah.nama_sekolah,
            },
            'token': {
                'refresh': str(refresh),
                'access': str(refresh.access_token),
            }
        }, status=status.HTTP_200_OK)

    except Student.DoesNotExist:
        return Response({
            'status': 404,
            'message': 'Username atau sekolah tidak ditemukan',
            'type': 'error'
        }, status=status.HTTP_404_NOT_FOUND)

    # **Pastikan selalu ada return `Response()` untuk semua kondisi!**
    return Response({
        'status': 500,
        'message': 'Terjadi kesalahan server',
        'type': 'error'
    }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

# @api_view(['POST'])
# @permission_classes([AllowAny])
# def upload_attendance_image(request):
#     """
#     API untuk upload gambar ke attendance
#     """
#     try:
#         data = request.data
#         photo_file = request.FILES.get('photo')  # Cek apakah ada file yang di-upload

#         if not photo_file:
#             return Response({'message': 'Gambar tidak boleh kosong'}, status=status.HTTP_400_BAD_REQUEST)

#         # Simpan gambar di dalam folder images/
#         image_path = os.path.join(UPLOAD_DIR, photo_file.name)
#         with open(image_path, "wb") as img_file:
#             for chunk in photo_file.chunks():
#                 img_file.write(chunk)

#         # Simpan ke database
#         attendance = Attendance.objects.create(
#             id=data["id"],
#             date=data["date"],
#             time=data["time"],
#             status=data["status"],
#             absen_type=data["absen_type"],
#             location=data["location"],
#             student_id=data["student_id"],
#             sekolah_id=data["sekolah_id"],
#             photo=image_path  # Simpan path gambar
#         )

#         return Response({
#             'status': 201,
#             'message': 'Gambar berhasil diunggah',
#             'data': AttendanceSerializer(attendance).data
#         }, status=status.HTTP_201_CREATED)

#     except Exception as e:
#         return Response({
#             'status': 500,
#             'message': f'Terjadi kesalahan: {str(e)}'
#         }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)




class StudentViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing student data.
    """
    queryset = Student.objects.all()
    serializer_class = StudentSerializer

    @swagger_auto_schema(
        operation_description="Get list of all students",
        responses={200: StudentSerializer(many=True)}
    )
    def list(self, request):
        try:
            students = self.get_queryset()
            serializer = self.get_serializer(students, many=True)
            return Response({
                'status': 200,
                'data': serializer.data,
                'message': 'ambil semua data user'
            })
        except Exception as e:
            return Response({
                'status': 500,
                'message': 'gagal',
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

class AttendanceViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing attendance records.
    """
    queryset = Attendance.objects.all()
    serializer_class = AttendanceSerializer
    permission_classes = [AllowAny]

    @swagger_auto_schema(
        operation_description="Get filtered attendance records",
        manual_parameters=[
            openapi.Parameter('student', openapi.IN_QUERY, description="Filter by student ID", type=openapi.TYPE_STRING),
            openapi.Parameter('school', openapi.IN_QUERY, description="Filter by school ID", type=openapi.TYPE_STRING),
            openapi.Parameter('date', openapi.IN_QUERY, description="Filter by date (YYYY-MM-DD)", type=openapi.TYPE_STRING),
        ],
        responses={200: AttendanceSerializer(many=True)}
    )
    def list(self, request, *args, **kwargs):
        try:
            queryset = self.get_queryset()
            serializer = self.get_serializer(queryset, many=True)
            return Response({
                'status': 200,
                'data': serializer.data,
                'message': 'Data absensi berhasil diambil'
            })
        except Exception as e:
            return Response({
                'status': 500,
                'message': str(e),
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

    @swagger_auto_schema(
        operation_description="Create new attendance record",
        request_body=AttendanceSerializer,
        responses={
            201: AttendanceSerializer,
            400: 'Invalid data',
            500: 'Server error'
        }
    )
    def create(self, request, *args, **kwargs):
        try:
            request.data['date'] = request.data.get('date', timezone.now().date())
            serializer = self.get_serializer(data=request.data)
            
            if not serializer.is_valid():
                return Response({
                    'status': 400,
                    'message': 'Data tidak valid',
                    'errors': serializer.errors,
                    'type': 'error'
                }, status=status.HTTP_400_BAD_REQUEST)

            self.perform_create(serializer)
            return Response({
                'status': 201,
                'data': serializer.data,
                'message': 'Absensi berhasil dicatat'
            }, status=status.HTTP_201_CREATED)
            
        except Exception as e:
            return Response({
                'status': 500,
                'message': str(e),
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

@swagger_auto_schema(
    method='get',
    operation_description="Get attendance image history for a user",
    manual_parameters=[
        openapi.Parameter('user_id', openapi.IN_PATH, description="User ID", type=openapi.TYPE_STRING, required=True),
    ],
    responses={
        200: openapi.Response('Success'),
        500: 'Server error'
    }
)
@api_view(['GET'])
def get_attendance_image_history(request, user_id):
    try:
        attendances = Attendance.objects.filter(
            student_id=user_id,
            photo__isnull=False
        ).order_by('-date', '-time').values(
            'absen_type',
            'photo',
            'location', 
            'time',
            'date'
        )

        return Response({
            'status': 200,
            'data': attendances,
            'message': 'Data riwayat foto absensi berhasil diambil'
        })
    except Exception as e:
        return Response({
            'status': 500,
            'message': str(e),
            'type': 'error'
        }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
    
class AttendancePermissionViewSet(viewsets.ModelViewSet):
    """
    ViewSet for managing attendance permission records.
    """
    queryset = AttendancePermission.objects.all()
    serializer_class = AttendancePermissionSerializer
    permission_classes = [AllowAny]

    @swagger_auto_schema(
        operation_description="Get filtered attendance permission records",
        manual_parameters=[
            openapi.Parameter('student', openapi.IN_QUERY, description="Filter by student ID", type=openapi.TYPE_STRING),
            openapi.Parameter('school', openapi.IN_QUERY, description="Filter by school ID", type=openapi.TYPE_STRING),
            openapi.Parameter('date', openapi.IN_QUERY, description="Filter by date (YYYY-MM-DD)", type=openapi.TYPE_STRING),
            openapi.Parameter('status', openapi.IN_QUERY, description="Filter by status (PENDING/APPROVED/REJECTED)", type=openapi.TYPE_STRING),
        ],
        responses={200: AttendancePermissionSerializer(many=True)}
    )
    def list(self, request, *args, **kwargs):
        try:
            queryset = self.get_queryset()
            
            # Apply filters
            student_id = request.query_params.get('student')
            school_id = request.query_params.get('school')
            date = request.query_params.get('date')
            status = request.query_params.get('status')

            if student_id:
                queryset = queryset.filter(student_id=student_id)
            if school_id:
                queryset = queryset.filter(sekolah_id=school_id)
            if date:
                queryset = queryset.filter(date=date)
            if status:
                queryset = queryset.filter(accept_status=status)

            serializer = self.get_serializer(queryset, many=True)
            return Response({
                'status': 200,
                'data': serializer.data,
                'message': 'Data izin berhasil diambil'
            })
        except Exception as e:
            return Response({
                'status': 500,
                'message': str(e),
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

    @swagger_auto_schema(
        operation_description="Create new attendance permission request",
        request_body=AttendancePermissionSerializer,
        responses={
            201: AttendancePermissionSerializer,
            400: 'Invalid data',
            500: 'Server error'
        }
    )
    def create(self, request, *args, **kwargs):
        try:
            serializer = self.get_serializer(data=request.data)
            if not serializer.is_valid():
                return Response({
                    'status': 400,
                    'message': 'Data tidak valid',
                    'errors': serializer.errors,
                    'type': 'error'
                }, status=status.HTTP_400_BAD_REQUEST)

            self.perform_create(serializer)
            return Response({
                'status': 201,
                'data': serializer.data,
                'message': 'Permintaan izin berhasil dibuat'
            }, status=status.HTTP_201_CREATED)
        except Exception as e:
            return Response({
                'status': 500,
                'message': str(e),
                'type': 'error'
            }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)