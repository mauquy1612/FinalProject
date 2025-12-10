$(document).ready(function () {
    $('#interviewSelect').on('change', function () {
        const interviewId = $(this).val();

        if (interviewId) {
            $.ajax({
                // DÙNG URL TƯƠNG ĐỐI
                url: 'get-offer-info',
                type: 'GET',
                data: { id: interviewId },
                success: function (response) {
                    console.log('Interview info: ', response);

                    // Map đúng tên field trong OfferCreateDTO
                    $('#candidate-name').val(response.candidateName || '');
                    $('#position').val(response.position || '');
                    $('#interview-notes').val(response.interviewNote || '');
                    $('#level').val(response.level || '');
                    $('#recruiter').val(response.recruiter || '');

                    // Hidden input
                    $('#interviewId').val(interviewId);

                    // Sau khi có dữ liệu mới enable các field còn lại
                    enableFields();
                },
                error: function (xhr, status, error) {
                    console.error('Error load interview info:', xhr.responseText || error);
                    alert('Không lấy được thông tin phỏng vấn.');
                }
            });
        } else {
            $('#candidate-name, #position, #level, #recruiter, #interview-notes').val('');
            $('#interviewId').val('');
        }
    });
});


function enableFields() {
    const hasInterview = $('#interviewSelect').val() !== '';

    console.log('enableFields, hasInterview =', hasInterview);

    const ids = [
        '#approver',
        '#contractType',
        '#offerDepartment',
        '#periodfrom',
        '#periodto',
        '#duedate',
        '#salary',
        '#OfferNote'
    ];

    // bật/tắt disabled cho cả đám control
    $(ids.join(',')).prop('disabled', !hasInterview);
}

$(document).ready(function () {
    $('#department').on('change', function () {
        console.log('department changed to:', this.value);
    });
});

document.addEventListener('DOMContentLoaded', function () {
    var dp = document.getElementById('department');
    console.log('department element on DOMContentLoaded =', dp);

    if (dp) {
        dp.addEventListener('change', function (e) {
            console.log('department changed, value =', e.target.value);
        });
    }
});
