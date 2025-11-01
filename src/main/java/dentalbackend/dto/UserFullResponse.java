package dentalbackend.dto;

import lombok.Builder;
import lombok.Data;
import dentalbackend.domain.UserRole;
import dentalbackend.domain.AuthProvider;

import java.time.Instant;

@Data
@Builder
public class UserFullResponse {
    private Long id;
    private String username;
    private String email;
    private UserRole role;
    private AuthProvider provider;
    private String providerId;
    private String fullName;
    private boolean emailVerified;
    private boolean enabled;

    private String themePreference;
    private String languagePreference;
    private String notificationPreference;
    private Instant createdAt;
    private Instant updatedAt;

    private Double debt;
    private String serviceStatus;
    private String avatarUrl;

    private UserProfileResponse profile; // nullable

    // preferences mirror (optional)
    private String prefTheme;
    private String prefLanguage;
    private String prefNotification;
    private String prefTimezone;
}

