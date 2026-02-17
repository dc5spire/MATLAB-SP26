i = 1;
nHours(i) = 0;
batteryPercentage(i) = 100;

while batteryPercentage(i) > 0 % one loop for all conditions
    if nHours(i) >= 24
        break
    end
    i = i + 1;
    nHours(i) = nHours(i-1) + 1;
   
    if batteryPercentage(i-1) >= 20 
    batteryPercentage(i) = batteryPercentage (i-1) - 7; % normal battery usage
    else 
         batteryPercentage(i) = batteryPercentage (i-1) - 3; % low power mode
    end
    batteryPercentage(i) = max(0, batteryPercentage(i)); % compares 0 and the value of battery then displays the largest value
    if batteryPercentage(i) == 0
        break
    end
end
  
j = 1; 
chargingHours(j) = 0;
chargingPercentage(j) = 0;

while chargingPercentage(j) < 100
    if chargingHours(j) >= 24
        break
    end
    j = j + 1;
    chargingHours(j) = chargingHours(j-1) + 1;
     
   

    if chargingPercentage(j-1) <= 80
         chargingPercentage(j) = chargingPercentage(j-1) + 1;
    else
         chargingPercentage(j) = chargingPercentage(j-1) + 0.5;
    end
end


nHours %#ok<NOPTS>
batteryPercentage %#ok<NOPTS>
plot(nHours,batteryPercentage,"-xr","LineWidth",1,'MarkerEdgeColor','r')
title('Battery Percentage per Hour')
xlabel('Time (Hours)')
xticks(0:2:24)
ylabel('Battery Percentage')
yticks(0:5:100)
hold on
plot(chargingHours,chargingPercentage,"-xg","LineWidth",1,'MarkerEdgeColor','g')
legend('Battery Depletion', 'Battery Charging')
grid on
