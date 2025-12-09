% Read GPS values from ThingSpeak
lat = thingSpeakRead(YOUR_CHANNEL_ID,'Fields',1,'NumPoints',50,'ReadKey','YOUR_READ_KEY');
lon = thingSpeakRead(YOUR_CHANNEL_ID,'Fields',2,'NumPoints',50,'ReadKey','YOUR_READ_KEY');

% Remove NaN
lat = lat(~isnan(lat));
lon = lon(~isnan(lon));

% If no data, exit
if isempty(lat) || isempty(lon)
    disp("No GPS data available");
    return;
end

% Calculate Total Distance traveled (in KM)
R = 6371;   % Earth Radius
dist = 0;

for i = 2:length(lat)
   dlat = deg2rad(lat(i) - lat(i-1));
   dlon = deg2rad(lon(i) - lon(i-1));
   a = sin(dlat/2)^2 + cos(deg2rad(lat(i-1))) * cos(deg2rad(lat(i))) * sin(dlon/2)^2;
   c = 2 * atan2(sqrt(a), sqrt(1-a));
   dist = dist + R * c;
end

% Display distance
disp("Total Distance (km):");
disp(dist);
