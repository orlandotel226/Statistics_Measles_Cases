let states = ["Jalisco", "Nuevo León", "Chihuahua", "Chiapas", "CDMX", "Aguascalientes", "Colima", "Nayarit", "Tabasco", "Sinaloa"];
$.each(states, function(index, state){
    $('#state').append(
        $('<option>').val(state).text(state)
    );
});


function updateGraphic(data){
    if (window.lineChartInstance) {
                window.lineChartInstance.destroy();
    }

    const ctx = document.getElementById("lineChart");

            window.lineChartInstance = new Chart(ctx, {
                type: "line",
                data: {
                    labels: data.dates,
                    datasets: [{
                        label: 'Casos Confirmados',
                        data: data.confirmed,
                        borderColor: 'red',
                        backgroundColor: 'rgba(255,0,0,0.6)',
                        tension: 0.3
                    }]
                }
        });
}

function updateGraphicBar(data){
    if (window.barChartInstance) {
                window.barChartInstance.destroy();
    }

    const ctx_bar = document.getElementById("barChart");

            window.barChartInstance = new Chart(ctx_bar, {
                type: "bar",
                data: {
                    labels: data.dates,
                    datasets: [{
                        label: 'Casos Confirmados',
                        data: data.confirmed,
                        backgroundColor: 'rgba(255,0,0,0.6)'
                    },
                    {
                        label: 'Casos Sospechosos',
                        data: data.suspected,
                        backgroundColor: 'rgba(230,100,0,1)'
                    }
                ]
                }
        });
}

function updateTable(data){
    let tbody = $("#dataTable");
    tbody.empty();

    for(let i=0; i<data.dates.length; i++){
        tbody.append(`
            <tr>
            <td>${data.list_states[i]}</td>
            <td>${data.dates[i]}</td>
            <td>${data.confirmed[i]}</td>
            <td>${data.suspected[i]}</td>
            </tr>`
        );
    }
}

function importantInformation(data){
    let totalConfirmed = $("#totalConfirmed");
    let totalSuspected = $("#totalSuspected");

    totalConfirmed.empty();
    totalSuspected.empty();

    let sumConfirmed = data.confirmed.reduce((a, b) => a + b, 0);
    let sumSuspected = data.suspected.reduce((a, b) => a + b, 0);

    totalConfirmed.text(sumConfirmed);
    totalSuspected.text(sumSuspected);
}

function highestValue(data){
    let stateSelected = $("#GeneralStaff");
    let peakDate = $("#PeakDate");
    
    stateSelected.empty();
    peakDate.empty();

    if(!data.confirmed || data.confirmed.length === 0) return;

    let maxValue = Math.max(...data.confirmed);
    let index = data.confirmed.indexOf(maxValue);

    stateSelected.text(data.list_states[index]);
    peakDate.text(data.dates[index]);

}

$(document).ready(function(){
$("#btnFilter").on("click", function(){

    let startDate = $("#startDate").val();
    let endDate = $("#endDate").val();
    let state = $("#state").val();
    

    $.ajax({
        url: "/Statistics_of_Measles_Cases/config/extract_data.php",
        method: "GET",
        data: {
            startDate: startDate,
            endDate: endDate,
            state: state
        },
        dataType: "json",
        success: function(data){

            if(!data || !Array.isArray(data.dates)){
            console.error("Respuesta inválida:", data);
            return;
        }

            
            if(data.error){
                alert(data.error);
                return;
        }
            
        updateGraphic(data);
        updateGraphicBar(data); 
        updateTable(data);
        importantInformation(data);
        highestValue(data);
        },
        error: function(xhr, status, error){
            console.error("Error:", error);
        }
        });
    });

});