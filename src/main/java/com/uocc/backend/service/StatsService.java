package com.uocc.backend.service;

import com.uocc.backend.dto.response.CountResponse;
import com.uocc.backend.dto.response.DashboardStatsResponse;
import com.uocc.backend.dto.response.IncidentSeverityCount;
import com.uocc.backend.dto.response.IncidentTypeCount;
import com.uocc.backend.repository.CameraRepository;
import com.uocc.backend.repository.IncidentRepository;
import com.uocc.backend.repository.SensorRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class StatsService {

    private final IncidentRepository incidentRepository;
    private final SensorRepository sensorRepository;
    private final CameraRepository cameraRepository;

    public CountResponse getActiveIncidentsCount() {
        long count = incidentRepository.countActiveIncidents();
        return new CountResponse(count);
    }

    public CountResponse getOnlineSensorsCount() {
        long count = sensorRepository.countOnlineSensors();
        return new CountResponse(count);
    }

    public CountResponse getOnlineCamerasCount() {
        long count = cameraRepository.countOnlineCameras();
        return new CountResponse(count);
    }

    public DashboardStatsResponse getDashboardStats() {
        return DashboardStatsResponse.builder()
                .activeIncidents(incidentRepository.countActiveIncidents())
                .onlineSensors(sensorRepository.countOnlineSensors())
                .onlineCameras(cameraRepository.countOnlineCameras())
                .resolvedIncidentsToday(0) // Implement with date filtering
                .averageResponseTimeMins(0.0) // Implement with calculation
                .build();
    }

    public List<IncidentTypeCount> getIncidentsByType() {
        List<Object[]> results = incidentRepository.countByType();
        return results.stream()
                .map(row -> new IncidentTypeCount((String) row[0], (Long) row[1]))
                .collect(Collectors.toList());
    }

    public List<IncidentSeverityCount> getIncidentsBySeverity() {
        List<Object[]> results = incidentRepository.countBySeverity();
        return results.stream()
                .map(row -> new IncidentSeverityCount((String) row[0], (Long) row[1]))
                .collect(Collectors.toList());
    }
}
