document.addEventListener('DOMContentLoaded', async function () {
     // get the current user
     await waitForUserData();
     const processButton = document.getElementById('process-button');
     const reminderButton = document.getElementById('reminder-button');
     if (me && me.role) {
          const role = parseInt(me.role);
          if (role === 4) {
               reminderButton.style.display = 'none';
               processButton.textContent = 'Submit Result';
               processButton.setAttribute('onclick', 'redirectToSubmitForm()');
          } else {
               processButton.textContent = 'Edit Interview';
               processButton.setAttribute('onclick', 'goToEditForm()');
          }
     }
});
function goPrev() {
     window.history.back();
}
function redirectToSubmitForm() {
     const id = window.location.pathname.split('/').pop();
     window.location.href = `/api/v1/interview/submit/${id}`
}

function goToEditForm() {
     const id = window.location.pathname.split('/').pop();
     window.location.href = `/api/v1/interview/edit/${id}`
}

function sendReminder() {
     const sendReminderModalSuccess = document.getElementById('sendReminderModalSuccess');
     const sendReminderModalError = document.getElementById('sendReminderModalError');
     initApi().then(api => {
          const id = window.location.pathname.split('/').pop();
          api.post(`/interview/send-reminder-now/${id}`).then(response => {
               console.log('Response: ', response);
               if (response) {
                    sendReminderModalSuccess.style.display = 'block';
                    clearErrors();
               } 
          }).catch(error => {
               console.log('Error:', error);
               sendReminderModalError.style.display = 'block';
          });
     })
}

function updateInterviewResult(resultCode) {
    const main = document.querySelector("main.app-content");
    if (!main) {
        alert("Không tìm thấy thẻ main");
        return;
    }

    const interviewId = main.getAttribute("data-id");
    if (!interviewId) {
        alert("Không tìm thấy interviewId");
        return;
    }
    const url = `../${interviewId}/update-result`;

    fetch(url, {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ result: resultCode })
    })
    .then(res => {
        if (res.ok) {
            location.reload();
        } else {
            return res.text().then(t => {
                alert(t || "Cập nhật kết quả thất bại");
            });
        }
    })
    .catch(() => {
        alert("Lỗi hệ thống");
    });
}
