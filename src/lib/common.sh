#!/bin/bash
#
# Synex Control - Common Functions Library
# src/lib/common.sh
#

set -e

# Detect system locale
LANG="${LANG:-en_US.UTF-8}"
CURRENT_LOCALE="${LANG%%.*}"

# Determine language (Spanish or English)
if [[ "$CURRENT_LOCALE" == es_* ]]; then
    LANG_CHOICE="es"
else
    LANG_CHOICE="en"
fi

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
DIM='\033[2m'
NC='\033[0m' # No Color

# Log directory
LOG_DIR="/var/log/synex-control"

# ============================================================================
# LANGUAGE STRINGS - SPANISH
# ============================================================================

declare -A MSGS_ES=(
    [info]="[INFO]"
    [success]="[ÉXITO]"
    [warning]="[ADVERTENCIA]"
    [error]="[ERROR]"
    [root_required]="Este comando requiere permisos de root"
    [root_required_log]="Intento de ejecución sin permisos de root"
    [yes_no_prompt]="(s/n): "
    [invalid_answer]="Por favor responde 's' o 'n'"
    [press_enter]="Presiona ENTER para continuar..."
    [invalid_username]="Nombre de usuario inválido"
    [username_too_long]="El nombre de usuario no puede exceder 32 caracteres"
    [invalid_ip]="Dirección IP inválida"
    [invalid_hostname]="Nombre de host inválido"
    [services_title]="Administración de Servicios"
    [view_all_status]="Ver estado de todos los servicios"
    [services_menu]="Menú Principal de Servicios"
    [service_ssh]="SSH"
    [service_samba]="SAMBA"
    [service_nfs]="NFS"
    [service_firewall]="FIREWALL (nftables)"
    [service_updates]="ACTUALIZACIONES AUTOMATICAS"
    [service_active]="Activo"
    [service_inactive]="Inactivo"
    [service_not_installed]="No instalado"
    [status_active]="[SUCCESS] ACTIVO"
    [status_inactive]="[WARNING] INACTIVO"
    [status_not_installed]="[ERROR] NO INSTALADO"
    [menu_view_all]="Ver estado de todos"
    [menu_back]="Salir"
    [exiting]="Saliendo..."
    [config_value_unchanged]="El valor es igual al actual. Sin cambios."
    [directory_created]="Directorio creado"
    [confirm_operation]="¿Confirmar operación? (s/n)"
    [cancel]="Cancelar"
    [menu_back-control]="Volver al menu principal"

    # MAIN MENU SYNEX CONTROL
    [main_title]="Synex Control - Administración del Sistema"
    [main_menu_users]="Gestión de Usuarios"
    [main_menu_network]="Configuración de Red"
    [main_menu_services]="Configuración de Servicios"
    [main_menu_exit]="Salir"
    [main_select_option]="Selecciona una opción: "
    [main_module_not_found]="Módulo no encontrado"
    [main_requires_root]="Este programa requiere privilegios de root"
    [main_goodbye]="Gracias por usar Synex Control"
    [main_invalid_option]="Opción inválida"
    [main_interrupted]="Operación interrumpida por el usuario"
    [main_interrupt_warning]="Esto puede haber causado problemas si había una operación en curso"
    
    # INPUT PROMPTS
    [input_esc_hint]="(ESC para volver)"
    [nav_esc_hint]="ESC vuelve al nivel anterior"
    [input_cancelled]="Entrada cancelada"
    [option_yes]="sí"
    [option_no]="no"
    [protocol_tcp]="TCP"
    [protocol_udp]="UDP"

    # SERVICIOS - GENERAL
    [services_title]="Centro de Control de Servicios - Synex"
    [services_menu]="Menú de Servicios"
    [service_status]="Estado del Servicio"
    [service_enabled]="Habilitado"
    [service_disabled]="Deshabilitado"
    [service_active]="Activo"
    [service_inactive]="Inactivo"
    [service_installed]="Instalado"
    [service_not_installed]="No instalado"
    [view_all_status]="Ver estado de todos los servicios"
    [activate_service]="Activar servicio"
    [deactivate_service]="Desactivar servicio"
    [configure_service]="Configurar servicio"
    [service_activating]="Activando servicio..."
    [service_deactivating]="Desactivando servicio..."
    [service_installing]="Instalando paquetes necesarios..."
    [service_installed_success]="Paquetes instalados correctamente"
    [service_started]="Servicio iniciado"
    [service_stopped]="Servicio detenido"
    [service_enabled_boot]="Servicio habilitado en el arranque"
    [service_disabled_boot]="Servicio deshabilitado en el arranque"

    # SSH
    [ssh_title]="Administración de SSH"
    [ssh_port]="Puerto SSH"
    [ssh_permit_root]="Permitir login de root"
    [ssh_password_auth]="Autenticación por contraseña"
    [ssh_port_change]="Cambiar puerto SSH"
    [ssh_new_port]="Nuevo puerto SSH"
    [ssh_permit_root_change]="Cambiar permiso de root login"
    [ssh_password_auth_change]="Cambiar autenticación por contraseña a:"
    [ssh_permit_root_change]="Cambiar PermitRootLogin"
    [ssh_invalid_port]="Puerto inválido. Usa un número entre 1 y 65535."
    [ssh_port_unchanged]="El nuevo puerto es igual al actual. Sin cambios."
    [ssh_port_changed_to]="Puerto SSH cambiado a:"
    [ssh_permit_root_changed_to]="PermitRootLogin cambiado a:"

    # SAMBA
    [samba_title]="Administración de Samba"
    [samba_workgroup]="Grupo de trabajo"
    [samba_workgroup_change]="Cambiar grupo de trabajo"
    [samba_share_created]="Compartición creada"
    [samba_new_workgroup]="Nuevo grupo de trabajo"
    [samba_default_workgroup]="SYNEX"

    # ============================================================================
    # SAMBA MODULE KEYS
    # ============================================================================

    # ESPAÑOL
    [samba_status_title]="SAMBA - ESTADO DEL SERVICIO"
    [samba_main_menu]="SAMBA - MENÚ PRINCIPAL"
    [samba_shares_configured]="Shares configurados"
    [samba_users_total]="Usuarios Samba"
    [samba_workgroup]="Workgroup"
    [samba_description]="Descripción"
    [samba_netbios_name]="Nombre NetBIOS"

    # Share management
    [samba_manage_shares]="Gestionar recursos compartidos"
    [samba_create_share]="Crear nuevo share"
    [samba_modify_share]="Modificar share existente"
    [samba_delete_share]="Eliminar share"
    [samba_view_share_details]="Ver detalles de un share"
    [samba_create_from_template]="Crear desde plantilla"
    [samba_shares_list]="Listado de recursos compartidos"
    [samba_no_shares]="No hay shares configurados"
    [samba_share_details]="Detalles del share"
    [samba_private]="Privado"
    [samba_public]="Público"
    [samba_users]="Usuarios"

    # Wizard
    [samba_create_share_wizard]="Crear nuevo share - Asistente"
    [samba_wizard_step]="Paso"
    [samba_share_name]="Nombre del share"
    [samba_share_name_prompt]="Nombre (alfanumérico, sin espacios)"
    [samba_directory_name]="Nombre del directorio"
    [samba_directory_prompt]="Nombre del directorio"
    [samba_base_path]="Ruta base"
    [samba_description_prompt]="Descripción (opcional)"
    [samba_access_type]="Tipo de acceso"
    [samba_public_ro]="Público - Solo lectura"
    [samba_public_rw]="Público - Lectura/Escritura"
    [samba_private]="Privado - Usuarios específicos"
    [samba_valid_users]="Usuarios autorizados"
    [samba_available_users]="Usuarios Samba disponibles"
    [samba_valid_users_prompt]="Usuarios/grupos (separados por espacios)"
    [samba_no_users_specified]="Debe especificar al menos un usuario"
    [samba_permissions]="Permisos"
    [samba_read_only]="Solo lectura"
    [samba_read_write]="Lectura/Escritura"
    [samba_skipped_public]="Omitido (share público)"
    [samba_ip_restrictions]="Restricciones de IP"
    [samba_allow_all_ips]="Permitir desde cualquier IP"
    [samba_restrict_ips]="Restringir por IP/subnet"
    [samba_hosts_allow_prompt]="IPs/subnets permitidas (ej: 192.168.1.0/24, 10.0.0.5)"
    [samba_recycle_bin]="Papelera de reciclaje"
    [samba_enable_recycle]="Habilitar papelera de reciclaje"
    [samba_browseable]="Visibilidad en red"
    [samba_visible_network]="Visible en el explorador de red"
    [samba_summary]="RESUMEN"
    [samba_share_name]="Share"
    [samba_share_information]="Información del Share"
    [samba_path]="Ruta"
    [samba_description]="Descripción"
    [samba_users]="Usuarios"
    [samba_type]="Tipo"
    [samba_file_mask]="Máscara de archivos"
    [samba_directory_mask]="Máscara de directorios"
    [samba_type]="Tipo"
    [samba_type_public_ro]="Público (solo lectura)"
    [samba_type_public_rw]="Público (lectura/escritura)"
    [samba_type_private]="Privado"
    [samba_allowed_hosts]="Hosts permitidos"
    [samba_creating_share]="Creando share..."
    [samba_share_created]="Share creado correctamente"
    [samba_share_creation_failed]="Error al crear el share"

    # Share modification/deletion
    [samba_share_to_modify]="Nombre del share a modificar"
    [samba_share_to_delete]="Nombre del share a eliminar"
    [samba_select_share_to_view]="Seleccionar share para ver detalles"
    [samba_select_share_to_manage]="Seleccionar share para gestionar usuarios"
    [samba_no_private_shares]="No hay shares privados configurados"
    [samba_share_not_found]="Share no encontrado"
    [samba_modify_warning]="La modificación requiere recrear el share"
    [samba_recreate_share]="Use eliminar + crear para modificar el share"
    [samba_delete_warning]="ADVERTENCIA: El share será eliminado de Samba"
    [samba_keep_directory]="Mantener el directorio (solo quitar de Samba)"
    [samba_delete_directory]="Eliminar el directorio permanentemente"
    [samba_share_removed]="Share eliminado de la configuración"
    [samba_directory_kept]="Directorio mantenido"
    [samba_directory_deleted]="Directorio eliminado"
    [samba_invalid_share_name]="Nombre de share inválido"
    [samba_share_exists]="El share ya existe"
    [samba_manage_share_users]="Gestionar usuarios de un share"
    [samba_share_to_manage]="Share a gestionar (presione enter para salir)"
    [samba_current_users]="Usuarios actuales"
    [samba_available_users]="Usuarios disponibles"
    [samba_no_available_users]="No hay usuarios disponibles para agregar"
    [samba_add_user_to_share]="Agregar usuario al share"
    [samba_remove_user_from_share]="Quitar usuario del share"
    [samba_user_to_add]="Usuario a agregar"
    [samba_user_to_remove]="Usuario a quitar"
    [samba_user_added_to_share]="Usuario agregado al share correctamente"
    [samba_user_removed_from_share]="Usuario quitado del share correctamente"
    [samba_user_already_in_share]="El usuario ya está en el share"
    [samba_user_not_in_share]="El usuario no está en el share"

    # User management
    [samba_manage_users]="Gestionar usuarios SAMBA"
    [samba_add_user]="Agregar usuario Samba"
    [samba_change_password]="Cambiar contraseña"
    [samba_toggle_user]="Habilitar/Deshabilitar usuario"
    [samba_delete_user]="Eliminar usuario Samba"
    [samba_users_list]="LISTADO DE USUARIOS SAMBA"
    [samba_no_users]="No hay usuarios Samba configurados"
    [samba_system_user]="Usuario del sistema"
    [samba_username_prompt]="Nombre de usuario"
    [samba_user_already_exists]="El usuario ya existe en Samba"
    [samba_user_not_in_system]="El usuario no existe en el sistema"
    [samba_create_system_user]="¿Crear usuario del sistema?"
    [samba_system_user_created]="Usuario del sistema creado"
    [samba_set_password]="Establecer contraseña para Samba"
    [samba_user_added]="Usuario Samba agregado correctamente"
    [samba_user_add_failed]="Error al agregar usuario"
    [samba_user_not_found]="Usuario no encontrado"
    [samba_new_password]="Nueva contraseña"
    [samba_password_changed]="Contraseña cambiada correctamente"
    [samba_password_change_failed]="Error al cambiar contraseña"
    [samba_delete_user_warning]="ADVERTENCIA: El usuario será eliminado de Samba"
    [samba_user_deleted]="Usuario eliminado correctamente"
    [samba_user_delete_failed]="Error al eliminar usuario"
    [samba_enable_user]="Habilitar usuario"
    [samba_disable_user]="Deshabilitar usuario"
    [samba_user_enabled]="Usuario habilitado"
    [samba_user_disabled]="Usuario deshabilitado"
    [samba_user_not_in_samba]="El usuario no existe en Samba"
    [samba_create_system_user_prompt]="¿Crear usuario del sistema?"
    [samba_system_user_required]="Se requiere usuario del sistema"
    [samba_user_added_to_group]="Usuario agregado al grupo sambashare"
    [samba_set_password_for]="Establecer contraseña Samba para el usuario: %s"
    [samba_user_config_failed]="Error al configurar usuario Samba"
    [samba_user_configured]="Usuario configurado en Samba correctamente"

    # ============================================
    # SAMBA - Password management
    # ============================================

    [samba_new_password]="Nueva contraseña"
    [samba_confirm_password]="Confirmar contraseña"
    [samba_password_mismatch]="Las contraseñas no coinciden"
    [samba_password_too_short]="La contraseña debe tener al menos 8 caracteres"
    [samba_password_changed]="Contraseña cambiada correctamente"
    [samba_password_change_failed]="Error al cambiar la contraseña"

    # Global configuration
    [samba_global_config]="Configuracion global"
    [samba_change_workgroup]="Cambiar workgroup"
    [samba_change_description]="Cambiar descripción del servidor"
    [samba_change_netbios]="Cambiar nombre NetBIOS"
    [samba_view_complete_config]="Ver configuración completa"
    [samba_current_label]="Actual"
    [samba_new_workgroup]="Nuevo workgroup"
    [samba_new_description]="Nueva descripción"
    [samba_new_netbios]="Nuevo nombre NetBIOS"
    [samba_workgroup_changed]="Workgroup cambiado correctamente"
    [samba_description_changed]="Descripción cambiada correctamente"
    [samba_netbios_changed]="Nombre NetBIOS cambiado correctamente"
    [samba_complete_config]="CONFIGURACIÓN COMPLETA DE SAMBA"

    # Monitoring
    [samba_monitoring]="Monitoreo de Samba"
    [samba_view_connections]="Ver conexiones activas"
    [samba_view_locks]="Ver archivos bloqueados"
    [samba_view_shares_usage]="Ver shares en uso"
    [samba_view_statistics]="Ver estadísticas"
    [samba_active_connections]="CONEXIONES ACTIVAS"
    [samba_no_connections]="No hay conexiones activas"
    [samba_locked_files]="ARCHIVOS BLOQUEADOS"
    [samba_no_locks]="No hay archivos bloqueados"
    [samba_shares_usage]="SHARES EN USO"
    [samba_no_shares_in_use]="No hay shares en uso"
    [samba_statistics]="ESTADÍSTICAS DE SAMBA"

    # Templates
    [samba_templates]="Plantillas de shares"
    [samba_template_public_docs]="Share público de documentos"
    [samba_template_private_project]="Share privado de proyecto"
    [samba_template_team_share]="Share de equipo"
    [samba_template_home_dirs]="Home directories automáticos"
    [samba_template_created]="Plantilla creada correctamente"
    [samba_team_name]="Nombre del equipo"
    [samba_home_dirs_info]="Esto habilitará directorios home para todos los usuarios"
    [samba_home_dirs_enabled]="Directorios home habilitados"
    [samba_home_dirs_already_enabled]="Los directorios home ya están habilitados"

    # Configuration & validation
    [samba_config_invalid]="Configuración de Samba inválida"
    [samba_config_restored]="Configuración restaurada desde backup"
    [samba_config_reloaded]="Configuración recargada correctamente"

    # NFS
    [nfs_title]="Administración de NFS"
    [nfs_share_dir]="Directorio a compartir"
    [nfs_share_perms]="Permisos de NFS"
    [nfs_subnet]="Subred permitida"
    [nfs_export_created]="Exportación NFS creada"
    [nfs_default_dir]="/srv/nfs/shared"
    [nfs_readwrite]="Lectura y escritura"
    [nfs_readonly]="Solo lectura"
    [nfs_change_directory]="Cambiar directorio de exportación"
    [nfs_change_subnet]="Cambiar subred permitida"
    [nfs_change_permissions]="Cambiar permisos (ro/rw)"
    [nfs_view_exports]="Ver exportaciones"
    [nfs_no_exports]="Sin exportaciones configuradas"
    [nfs_new_directory_prompt]="Nuevo directorio (actual"
    [nfs_export_dir_changed_to]="Directorio de exportación cambiado a:"
    [nfs_no_export_configured]="No hay exportación configurada"
    [nfs_permissions_changed_to]="Permisos NFS cambiados a:"
    [nfs_current_exports]="Exportaciones actuales"
    [nfs_export_status]="Estado de exportación"
    [nfs_cannot_show_exports]="No se puede mostrar exportaciones en este momento"
    [nfs_not_active]="NFS no está activo"
    [nfs_manage_subnets]="Gestionar subredes permitidas"
    [nfs_subnet_example]="Ejemplo: 192.168.122.0/24,192.1.1.0/24,10.0.0.0/8"
    [nfs_current_label]="Actual"
    [nfs_new_subnets_prompt]="Nuevas subredes (separadas por coma)"
    [nfs_invalid_subnet]="Subred inválida:"
    [nfs_invalid_subnet_format]="Formato de subred inválido. Usa: 192.168.122.0/24,192.1.1.0/24"
    [nfs_subnets_changed_to]="Subredes cambiadas a:"
    [nfs_base_path_info]="Ruta base"
    [nfs_invalid_directory_name]="Nombre de directorio inválido (no usar /  \\ : * ? \" < > |)"

    # FIREWALL
    [firewall_title]="Administración de Firewall"
    [firewall_status]="Estado del Firewall"
    [firewall_open_ports]="Puertos abiertos"
    [firewall_manage_ports]="Gestionar puertos"
    [firewall_open_port]="Abrir puerto"
    [firewall_close_port]="Cerrar puerto"
    [firewall_port_number]="Número de puerto"
    [firewall_port_protocol]="Protocolo (tcp/udp)"
    [firewall_port_range]="Rango de puertos (inicio:fin)"
    [firewall_port_opened]="Puerto abierto"
    [firewall_port_closed]="Puerto cerrado"
    [firewall_title]="Administración de Firewall"
    [firewall_listening_ports]="Puertos escuchando en el sistema"
    [firewall_detecting_ports]="Detectando puertos activos"
    [firewall_port_opened]="Puerto abierto"
    [firewall_currently_detected]="Puertos detectados actualmente"
    [firewall_port_to_open]="Puerto a abrir"
    [firewall_invalid_port]="Puerto inválido (1-65535)"
    [firewall_port_already_open]="Puerto ya está abierto"
    [firewall_active_rules]="Reglas activas"
    [firewall_port_to_close]="Puerto a cerrar"
    [firewall_port_not_in_rules]="Puerto no está en las reglas"
    [firewall_port_closed]="Puerto cerrado"
    [firewall_open_port]="Abrir puerto"
    [firewall_close_port]="Cerrar puerto"
    [firewall_view_rules]="Ver reglas activas"
    [firewall_port_format_help]="Formato: 80 (puerto único) | 80,443,8080 (múltiples) | 8000:9000 (rango)"
    [firewall_invalid_range]="Rango inválido: inicio debe ser menor que fin"
    [firewall_invalid_format]="Formato de puerto inválido"
    [firewall_ports_failed]="puertos no se pudieron abrir"
    [firewall_protocol]="Selecciona protocolo"
    [firewall_both]="TCP y UDP (ambos)"
    [firewall_saving_rules]="Guardando reglas en /etc/nftables.conf"
    [firewall_rules_saved]="Reglas guardadas en /etc/nftables.conf"
    [firewall_rules_save_failed]="Error al guardar reglas"
    [firewall_disabled_log]="Firewall nftables deshabilitado"
    [firewall_processing_ports]="Procesando puertos..."
    [firewall_ports_opened_summary]="Abiertos:"
    [firewall_ports_closed_summary]="Cerrados:"
    [updates_in_progress]="[ACTUALIZACIONES - IMPLEMENTACIÓN EN PROGRESO]"
    [firewall_enabled_log]="Firewall habilitado y configurado"
    [none]="Ninguno"

    # ACTUALIZACIONES
    [updates_title]="Administración de Actualizaciones Automáticas"
    [updates_status]="Estado de actualizaciones automáticas"
    [updates_download_hour]="Hora de descarga"
    [updates_install_hour]="Hora de instalación"
    [updates_days]="Días de la semana"
    [updates_days_help]="Ejemplos: 0 (domingo), 3 (miércoles), 0,2,4,6 (alternos), 0-6 (todos)"
    [updates_default_days]="0-6"
    [updates_configured]="Actualizaciones automáticas configuradas"
    [updates_change_download_time]="Cambiar hora de descarga"
    [updates_change_install_time]="Cambiar hora de instalación"
    [updates_change_days]="Cambiar días de actualización"
    [updates_new_download_time]="Nueva hora de descarga (HH:MM)"
    [updates_new_install_time]="Nueva hora de instalación (HH:MM)"
    [updates_select_days_option]="Selecciona opción de días"
    [updates_all_days]="Todos los días (0-6)"
    [updates_custom_days]="Personalizado"
    [updates_enter_custom_days]="Ingresa días (ej: 0-6, 1,3,5, 0,2-4,6)"
    [updates_invalid_time_format]="Formato de hora inválido. Usa HH:MM (00:00 - 23:59)"
    [updates_invalid_days_format]="Formato de días inválido. Usa: 0-6, 1,3,5 o 0,2-4,6"
    [updates_time_changed]="Horario cambiado correctamente"
    [updates_days_changed]="Días cambiados correctamente"
    [updates_example_time]="Ejemplo: 02:00, 14:30, 23:00"
    [updates_current_label]="Actual"

    # OPCIONES
    [select_option]="Selecciona una opción"
    [invalid_option]="Opción inválida"
    [operation_cancelled]="Operación cancelada"
    [back]="Volver"

    # BREADCRUMBS
    [bc_users]="Usuarios"
    [bc_groups]="Grupos"
    [bc_users_list]="Lista de usuarios"
    [bc_groups_list]="Lista de grupos"
    [bc_network]="Red"
    [bc_services]="Servicios"
    [bc_shares]="Shares"
    [bc_samba_users]="Usuarios"
    [bc_configuration]="Configuración"
    [bc_monitoring]="Monitoreo"
    [bc_updates]="Actualizaciones"
    [bc_details_of]="Detalles de"

    # PAGER/PAGINATION
    [pager_command]="Selecciona"
    [pager_page]="Página"
    [pager_filter]="Filtro"
    [pager_next_page]="Siguiente"
    [pager_prev_page]="Anterior"
    [pager_select]="Seleccionar"
    [pager_clear_filter]="Borrar filtro"
    [pager_search_pattern]="Patrón de búsqueda"
    [pager_no_results]="No se encontraron resultados para"
    [pager_no_results_msg]="No se encontraron resultados. Presiona ENTER..."
    [pager_back]="Volver"

    # USER/GROUP DETAILS
    [user_info_title]="Información del Usuario"
    [user_info_username]="Nombre de usuario"
    [user_info_uid]="UID"
    [user_info_gid]="GID"
    [user_info_fullname]="Nombre completo"
    [user_info_home]="Directorio home"
    [user_info_shell]="Shell"
    [user_info_groups]="Grupos"
    [user_not_found]="Usuario no encontrado"
    [group_info_title]="Información del Grupo"
    [group_info_name]="Nombre del grupo"
    [group_info_gid]="GID"
    [group_info_members]="Miembros"
    [group_info_no_members]="(ninguno)"
    [group_not_found]="Grupo no encontrado"
    [info_go_back]="Presiona ENTER para volver..."
)

# ============================================================================
# LANGUAGE STRINGS - ENGLISH
# ============================================================================

declare -A MSGS_EN=(
    [info]="[INFO]"
    [success]="[SUCCESS]"
    [warning]="[WARNING]"
    [error]="[ERROR]"
    [root_required]="This command requires root privileges"
    [root_required_log]="Execution attempt without root privileges"
    [yes_no_prompt]="(y/n): "
    [invalid_answer]="Please answer 'y' or 'n'"
    [press_enter]="Press ENTER to continue..."
    [invalid_username]="Invalid username"
    [username_too_long]="Username cannot exceed 32 characters"
    [invalid_ip]="Invalid IP address"
    [invalid_hostname]="Invalid hostname"
    [services_title]="Services Administration"
    [view_all_status]="View all services status"
    [services_menu]="Main Services Menu"
    [service_ssh]="SSH"
    [service_samba]="SAMBA"
    [service_nfs]="NFS"
    [service_firewall]="FIREWALL (nftables)"
    [service_updates]="AUTOMATIC UPDATES"
    [service_active]="Active"
    [service_inactive]="Inactive"
    [service_not_installed]="Not installed"
    [status_active]="[SUCCESS] ACTIVE"
    [status_inactive]="[WARNING] INACTIVE"
    [status_not_installed]="[ERROR] NOT INSTALLED"
    [menu_view_all]="View all services"
    [menu_back]="Exit"
    [exiting]="Exiting..."
    [config_value_unchanged]="The value is the same as current. No changes."
    [confirm_operation]="Confirm operation? (y/n)"
    [cancel]="Cancel"
    [menu_back-control]="Return to main menu"


    # MAIN MENU SYNEX CONTROL
    [main_title]="Synex Control - System Administration"
    [main_menu_users]="User Management"
    [main_menu_network]="Network Configuration"
    [main_menu_services]="Services Configuration"
    [main_menu_exit]="Exit"
    [main_select_option]="Select an option: "
    [main_module_not_found]="Module not found"
    [main_requires_root]="This program requires root privileges"
    [main_goodbye]="Thank you for using Synex Control"
    [main_invalid_option]="Invalid option"
    [main_interrupted]="Operation interrupted by user"
    [main_interrupt_warning]="This may have caused issues if an operation was in progress"
    
    # INPUT PROMPTS
    [input_esc_hint]="(ESC to go back)"
    [nav_esc_hint]="ESC goes back one level"
    [input_cancelled]="Input cancelled"
    [option_yes]="yes"
    [option_no]="no"
    [protocol_tcp]="TCP"
    [protocol_udp]="UDP"

    # SERVICES - GENERAL
    [services_title]="Services Control Center - Synex"
    [services_menu]="Services Menu"
    [service_status]="Service Status"
    [service_enabled]="Enabled"
    [service_disabled]="Disabled"
    [service_active]="Active"
    [service_inactive]="Inactive"
    [service_installed]="Installed"
    [service_not_installed]="Not installed"
    [view_all_status]="View status of all services"
    [activate_service]="Activate service"
    [deactivate_service]="Deactivate service"
    [configure_service]="Configure service"
    [service_activating]="Activating service..."
    [service_deactivating]="Deactivating service..."
    [service_installing]="Installing required packages..."
    [service_installed_success]="Packages installed successfully"
    [service_started]="Service started"
    [service_stopped]="Service stopped"
    [service_enabled_boot]="Service enabled at boot"
    [service_disabled_boot]="Service disabled at boot"

    # SSH
    [ssh_title]="SSH Administration"
    [ssh_port]="SSH Port"
    [ssh_permit_root]="Permit root login"
    [ssh_password_auth]="Password authentication"
    [ssh_port_change]="Change SSH port"
    [ssh_new_port]="New SSH port"
    [ssh_permit_root_change]="Change root login permission"
    [ssh_password_auth_change]="Change password authentication to:"
    [ssh_permit_root_change]="Change PermitRootLogin"
    [ssh_invalid_port]="Invalid port. Use a number between 1 and 65535."
    [ssh_port_unchanged]="The new port is the same as current. No changes."
    [ssh_port_changed_to]="SSH port changed to:"
    [ssh_permit_root_changed_to]="PermitRootLogin changed to:"

    # SAMBA
    [samba_title]="Samba Administration"
    [samba_workgroup]="Workgroup"
    [samba_workgroup_change]="Change workgroup"
    [samba_share_created]="Share created"
    [samba_new_workgroup]="New workgroup"
    [samba_default_workgroup]="SYNEX"

    # ============================================================================
    # SAMBA MODULE KEYS
    # ============================================================================

    [samba_status_title]="SAMBA - SERVICE STATUS"
    [samba_main_menu]="SAMBA - MAIN MENU"
    [samba_shares_configured]="Configured shares"
    [samba_users_total]="Samba users"
    [samba_workgroup]="Workgroup"
    [samba_description]="Description"
    [samba_netbios_name]="NetBIOS Name"

    # Share management
    [samba_manage_shares]="Manage shares"
    [samba_create_share]="Create new share"
    [samba_modify_share]="Modify existing share"
    [samba_delete_share]="Delete share"
    [samba_view_share_details]="View share details"
    [samba_create_from_template]="Create from template"
    [samba_shares_list]="Shares list"
    [samba_no_shares]="No shares configured"
    [samba_share_details]="Share details"
    [samba_private]="Private"
    [samba_public]="Public"
    [samba_users]="Users"

    # Wizard
    [samba_create_share_wizard]="Create new share - Wizard"
    [samba_wizard_step]="Step"
    [samba_share_name]="Share name"
    [samba_share_name_prompt]="Name (alphanumeric, no spaces)"
    [samba_directory_name]="Directory name"
    [samba_directory_prompt]="Directory name"
    [samba_base_path]="Base path"
    [samba_description_prompt]="Description (optional)"
    [samba_access_type]="Access type"
    [samba_public_ro]="Public - Read only"
    [samba_public_rw]="Public - Read/Write"
    [samba_private]="Private - Specific users"
    [samba_valid_users]="Authorized users"
    [samba_available_users]="Available Samba users"
    [samba_valid_users_prompt]="Users/groups (space separated)"
    [samba_no_users_specified]="Must specify at least one user"
    [samba_permissions]="Permissions"
    [samba_read_only]="Read only"
    [samba_read_write]="Read/Write"
    [samba_skipped_public]="Skipped (public share)"
    [samba_ip_restrictions]="IP restrictions"
    [samba_allow_all_ips]="Allow from any IP"
    [samba_restrict_ips]="Restrict by IP/subnet"
    [samba_hosts_allow_prompt]="Allowed IPs/subnets (e.g.: 192.168.1.0/24, 10.0.0.5)"
    [samba_recycle_bin]="Recycle bin"
    [samba_enable_recycle]="Enable recycle bin"
    [samba_browseable]="Network visibility"
    [samba_visible_network]="Visible in network browser"
    [samba_summary]="SUMMARY"
    [samba_share_name]="Share"
    [samba_share_information]="Share Information"
    [samba_path]="Path"
    [samba_description]="Description"
    [samba_users]="Users"
    [samba_type]="Type"
    [samba_file_mask]="File mask"
    [samba_directory_mask]="Directory mask"
    [samba_type]="Type"
    [samba_type_public_ro]="Public (read only)"
    [samba_type_public_rw]="Public (read/write)"
    [samba_type_private]="Private"
    [samba_allowed_hosts]="Allowed hosts"
    [samba_creating_share]="Creating share..."
    [samba_share_created]="Share created successfully"
    [samba_share_creation_failed]="Failed to create share"

    # Share modification/deletion
    [samba_share_to_modify]="Share name to modify"
    [samba_share_to_delete]="Share name to delete"
    [samba_select_share_to_view]="Select share to view details"
    [samba_select_share_to_manage]="Select share to manage users"
    [samba_no_private_shares]="No private shares configured"
    [samba_share_not_found]="Share not found"
    [samba_modify_warning]="Modification requires recreating the share"
    [samba_recreate_share]="Use delete + create to modify the share"
    [samba_delete_warning]="WARNING: Share will be removed from Samba"
    [samba_keep_directory]="Keep directory (only remove from Samba)"
    [samba_delete_directory]="Delete directory permanently"
    [samba_share_removed]="Share removed from configuration"
    [samba_directory_kept]="Directory kept"
    [samba_directory_deleted]="Directory deleted"
    [samba_invalid_share_name]="Invalid share name"
    [samba_share_exists]="Share already exists"
    [samba_manage_share_users]="Manage share users"
    [samba_share_to_manage]="Share to manage (press enter to exit)"
    [samba_current_users]="Current users"
    [samba_available_users]="Available users"
    [samba_no_available_users]="No users available to add"
    [samba_add_user_to_share]="Add user to share"
    [samba_remove_user_from_share]="Remove user from share"
    [samba_user_to_add]="User to add"
    [samba_user_to_remove]="User to remove"
    [samba_user_added_to_share]="User added to share successfully"
    [samba_user_removed_from_share]="User removed from share successfully"
    [samba_user_already_in_share]="User already in share"
    [samba_user_not_in_share]="User not in share"

    # User management
    [samba_manage_users]="Manage Samba users"
    [samba_add_user]="Add Samba user"
    [samba_change_password]="Change password"
    [samba_toggle_user]="Enable/Disable user"
    [samba_delete_user]="Delete Samba user"
    [samba_users_list]="SAMBA USERS LIST"
    [samba_no_users]="No Samba users configured"
    [samba_system_user]="System user"
    [samba_username_prompt]="Username"
    [samba_user_already_exists]="User already exists in Samba"
    [samba_user_not_in_system]="User does not exist in system"
    [samba_create_system_user]="Create system user?"
    [samba_system_user_created]="System user created"
    [samba_set_password]="Set Samba password"
    [samba_user_added]="Samba user added successfully"
    [samba_user_add_failed]="Failed to add user"
    [samba_user_not_found]="User not found"
    [samba_new_password]="New password"
    [samba_password_changed]="Password changed successfully"
    [samba_password_change_failed]="Failed to change password"
    [samba_delete_user_warning]="WARNING: User will be removed from Samba"
    [samba_user_deleted]="User deleted successfully"
    [samba_user_delete_failed]="Failed to delete user"
    [samba_enable_user]="Enable user"
    [samba_disable_user]="Disable user"
    [samba_user_enabled]="User enabled"
    [samba_user_disabled]="User disabled"
    [samba_user_not_in_samba]="User does not exist in Samba"
    [samba_create_system_user_prompt]="Create system user?"
    [samba_system_user_required]="System user required"
    [samba_user_added_to_group]="User added to sambashare group"
    [samba_set_password_for]="Set Samba password for user: %s"
    [samba_user_config_failed]="Failed to configure Samba user"
    [samba_user_configured]="User configured in Samba successfully"

    # ============================================
    # SAMBA - Password management
    # ============================================

    [samba_new_password]="New password"
    [samba_confirm_password]="Confirm password"
    [samba_password_mismatch]="Passwords do not match"
    [samba_password_too_short]="Password must be at least 8 characters"
    [samba_password_changed]="Password changed successfully"
    [samba_password_change_failed]="Failed to change password"

    # Global configuration
    [samba_global_config]="Global configuration"
    [samba_change_workgroup]="Change workgroup"
    [samba_change_description]="Change server description"
    [samba_change_netbios]="Change NetBIOS name"
    [samba_view_complete_config]="View complete configuration"
    [samba_current_label]="Current"
    [samba_new_workgroup]="New workgroup"
    [samba_new_description]="New description"
    [samba_new_netbios]="New NetBIOS name"
    [samba_workgroup_changed]="Workgroup changed successfully"
    [samba_description_changed]="Description changed successfully"
    [samba_netbios_changed]="NetBIOS name changed successfully"
    [samba_complete_config]="COMPLETE SAMBA CONFIGURATION"

    # Monitoring
    [samba_monitoring]="Samba monitoring"
    [samba_view_connections]="View active connections"
    [samba_view_locks]="View locked files"
    [samba_view_shares_usage]="View shares in use"
    [samba_view_statistics]="View statistics"
    [samba_active_connections]="ACTIVE CONNECTIONS"
    [samba_no_connections]="No active connections"
    [samba_locked_files]="LOCKED FILES"
    [samba_no_locks]="No locked files"
    [samba_shares_usage]="SHARES IN USE"
    [samba_no_shares_in_use]="No shares in use"
    [samba_statistics]="SAMBA STATISTICS"

    # Templates
    [samba_templates]="Share templates"
    [samba_template_public_docs]="Public documents share"
    [samba_template_private_project]="Private project share"
    [samba_template_team_share]="Team share"
    [samba_template_home_dirs]="Automatic home directories"
    [samba_template_created]="Template created successfully"
    [samba_team_name]="Team name"
    [samba_home_dirs_info]="This will enable home directories for all users"
    [samba_home_dirs_enabled]="Home directories enabled"
    [samba_home_dirs_already_enabled]="Home directories already enabled"

    # Configuration & validation
    [samba_config_invalid]="Invalid Samba configuration"
    [samba_config_restored]="Configuration restored from backup"
    [samba_config_reloaded]="Configuration reloaded successfully"

    # NFS
    [nfs_title]="NFS Administration"
    [nfs_share_dir]="Directory to share"
    [nfs_share_perms]="NFS permissions"
    [nfs_subnet]="Allowed subnet"
    [nfs_export_created]="NFS export created"
    [nfs_default_dir]="/srv/nfs/shared"
    [nfs_readwrite]="Read and write"
    [nfs_readonly]="Read only"
    [nfs_change_directory]="Change export directory"
    [nfs_change_subnet]="Change allowed subnet"
    [nfs_change_permissions]="Change permissions (ro/rw)"
    [nfs_view_exports]="View exports"
    [nfs_no_exports]="No exports configured"
    [nfs_new_directory_prompt]="New directory (current"
    [nfs_export_dir_changed_to]="Export directory changed to:"
    [nfs_no_export_configured]="No export configured"
    [nfs_permissions_changed_to]="NFS permissions changed to:"
    [nfs_current_exports]="Current exports"
    [nfs_export_status]="Export status"
    [nfs_cannot_show_exports]="Cannot show exports at this time"
    [nfs_not_active]="NFS is not active"
    [nfs_manage_subnets]="Manage allowed subnets"
    [nfs_subnet_example]="Example: 192.168.122.0/24,192.1.1.0/24,10.0.0.0/8"
    [nfs_current_label]="Current"
    [nfs_new_subnets_prompt]="New subnets (comma separated)"
    [nfs_invalid_subnet]="Invalid subnet:"
    [nfs_invalid_subnet_format]="Invalid subnet format. Use: 192.168.122.0/24,192.1.1.0/24"
    [nfs_subnets_changed_to]="Subnets changed to:"
    [nfs_base_path_info]="Base path"
    [nfs_invalid_directory_name]="Invalid directory name (do not use /  \\ : * ? \" < > |)"

    # FIREWALL
    [firewall_title]="Firewall Administration"
    [firewall_status]="Firewall Status"
    [firewall_open_ports]="Open ports"
    [firewall_manage_ports]="Manage ports"
    [firewall_open_port]="Open port"
    [firewall_close_port]="Close port"
    [firewall_port_number]="Port number"
    [firewall_port_protocol]="Protocol (tcp/udp)"
    [firewall_port_range]="Port range (start:end)"
    [firewall_port_opened]="Port opened"
    [firewall_port_closed]="Port closed"
    [firewall_title]="Firewall Administration"
    [firewall_listening_ports]="Ports listening on the system"
    [firewall_detecting_ports]="Detecting active ports"
    [firewall_port_opened]="Port opened"
    [firewall_currently_detected]="Currently detected ports"
    [firewall_port_to_open]="Port to open"
    [firewall_invalid_port]="Invalid port (1-65535)"
    [firewall_port_already_open]="Port is already open"
    [firewall_active_rules]="Active rules"
    [firewall_port_to_close]="Port to close"
    [firewall_port_not_in_rules]="Port is not in the rules"
    [firewall_port_closed]="Port closed"
    [firewall_open_port]="Open port"
    [firewall_close_port]="Close port"
    [firewall_view_rules]="View active rules"
    [firewall_port_format_help]="Format: 80 (single port) | 80,443,8080 (multiple) | 8000:9000 (range)"
    [firewall_invalid_range]="Invalid range: start must be less than end"
    [firewall_invalid_format]="Invalid port format"
    [firewall_ports_failed]="ports could not be opened"
    [firewall_protocol]="Select protocol"
    [firewall_both]="TCP and UDP (both)"
    [firewall_saving_rules]="Saving rules to /etc/nftables.conf"
    [firewall_rules_saved]="Rules saved to /etc/nftables.conf"
    [firewall_rules_save_failed]="Error saving rules"
    [firewall_disabled_log]="nftables firewall disabled"
    [firewall_processing_ports]="Processing ports..."
    [firewall_ports_opened_summary]="Opened:"
    [firewall_ports_closed_summary]="Closed:"
    [updates_in_progress]="[UPDATES - IMPLEMENTATION IN PROGRESS]"
    [firewall_enabled_log]="Firewall enabled and configured"
    [none]="None"

    # UPDATES
    [updates_title]="Automatic Updates Administration"
    [updates_status]="Automatic updates status"
    [updates_download_hour]="Download time"
    [updates_install_hour]="Installation time"
    [updates_days]="Days of week"
    [updates_days_help]="Examples: 0 (Sunday), 3 (Wednesday), 0,2,4,6 (alternating), 0-6 (all)"
    [updates_default_days]="0-6"
    [updates_configured]="Automatic updates configured"
    [updates_change_download_time]="Change download time"
    [updates_change_install_time]="Change installation time"
    [updates_change_days]="Change update days"
    [updates_new_download_time]="New download time (HH:MM)"
    [updates_new_install_time]="New installation time (HH:MM)"
    [updates_select_days_option]="Select days option"
    [updates_all_days]="All days (0-6)"
    [updates_custom_days]="Custom"
    [updates_enter_custom_days]="Enter days (e.g: 0-6, 1,3,5, 0,2-4,6)"
    [updates_invalid_time_format]="Invalid time format. Use HH:MM (00:00 - 23:59)"
    [updates_invalid_days_format]="Invalid days format. Use: 0-6, 1,3,5 or 0,2-4,6"
    [updates_time_changed]="Time changed successfully"
    [updates_days_changed]="Days changed successfully"
    [updates_example_time]="Example: 02:00, 14:30, 23:00"
    [updates_current_label]="Current"

    # OPTIONS
    [select_option]="Select an option"
    [invalid_option]="Invalid option"
    [operation_cancelled]="Operation cancelled"
    [back]="Back"

    # BREADCRUMBS
    [bc_users]="Users"
    [bc_groups]="Groups"
    [bc_users_list]="Users List"
    [bc_groups_list]="Groups List"
    [bc_network]="Network"
    [bc_services]="Services"
    [bc_shares]="Shares"
    [bc_samba_users]="Users"
    [bc_configuration]="Configuration"
    [bc_monitoring]="Monitoring"
    [bc_updates]="Updates"
    [bc_details_of]="Details of"

    # PAGER/PAGINATION
    [pager_command]="Select"
    [pager_page]="Page"
    [pager_filter]="Filter"
    [pager_next_page]="Next"
    [pager_prev_page]="Previous"
    [pager_select]="Select"
    [pager_clear_filter]="Clear filter"
    [pager_search_pattern]="Search pattern"
    [pager_no_results]="No results found for"
    [pager_no_results_msg]="No results found. Press ENTER..."
    [pager_back]="Back"

    # USER/GROUP DETAILS
    [user_info_title]="User Information"
    [user_info_username]="Username"
    [user_info_uid]="UID"
    [user_info_gid]="GID"
    [user_info_fullname]="Full name"
    [user_info_home]="Home directory"
    [user_info_shell]="Shell"
    [user_info_groups]="Groups"
    [user_not_found]="User not found"
    [group_info_title]="Group Information"
    [group_info_name]="Group name"
    [group_info_gid]="GID"
    [group_info_members]="Members"
    [group_info_no_members]="(none)"
    [group_not_found]="Group not found"
    [info_go_back]="Press ENTER to go back..."
)

# ============================================================================
# MESSAGE FUNCTION
# ============================================================================

msg() {
    local key="$1"

    if [ "$LANG_CHOICE" = "es" ]; then
        echo "${MSGS_ES[$key]:-$key}"
    else
        echo "${MSGS_EN[$key]:-$key}"
    fi
}

# ============================================================================
# OUTPUT FUNCTIONS
# ============================================================================

print_info() {
    echo -e "$(tput bold)$1$(tput sgr0)"
}

print_success() {
    echo -e "${GREEN}$(msg success)${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}$(msg warning)${NC} $1"
}

print_error() {
    echo -e "${RED}$(msg error)${NC} $1"
}

# ============================================================================
# LOGGING FUNCTION
# ============================================================================

log_message() {
    local level="$1"
    local message="$2"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    mkdir -p "$LOG_DIR"
    echo "[$timestamp] [$level] $message" >> "$LOG_DIR/synex-control.log"
}

# ============================================================================
# ROOT CHECK FUNCTION
# ============================================================================

check_root() {
    if [ "$EUID" -ne 0 ]; then
        print_error "$(msg root_required)"
        log_message "ERROR" "$(msg root_required_log)"
        sudo "$0" "$@"
        exit $?
    fi
}

# ============================================================================
# YES/NO QUESTION FUNCTION
# ============================================================================

ask_yes_no() {
    local prompt="$1"
    local response

    while true; do
        read -p "$prompt $(msg yes_no_prompt)" response
        case "$response" in
            s|S|y|Y|es|yes|YES)
                return 0
                ;;
            n|N|no|NO)
                return 1
                ;;
            *)
                print_error "$(msg invalid_answer)"
                ;;
        esac
    done
}

# ============================================================================
# PAUSE FUNCTION
# ============================================================================

pause_execution() {
    read -p "$(msg press_enter)"
}

# ============================================================================
# NAVIGATION HELPERS
# ============================================================================

# Return to the Synex Control main menu from any depth.
# Modules run as child processes of the launcher, so exiting the module
# hands control back to the launcher loop, which redraws the main menu.
nav_to_main() {
    exit 0
}

# Print the navigation hint below the "0)" entry of a menu
print_nav_hint() {
    echo -e "     ${DIM}$(msg nav_esc_hint)${NC}"
}

# ============================================================================
# INPUT FUNCTIONS - Handle special keys and filter garbage
# ============================================================================

# Internal function to read input filtering special keys
# Args: $1 = prompt, $2 = variable name to store result, $3 = "menu" for ESC handling
_read_filtered_input() {
    local prompt="$1"
    local var_name="$2"
    local mode="$3"
    local char
    local input=""

    printf "%s" "$prompt"

    while true; do
        # Read one character at a time
        IFS= read -rsn1 char

        # Check for ESC key
        if [[ "$char" == $'\x1b' ]]; then
            # Read potential escape sequence
            read -rsn1 -t 0.1 char2 || true
            if [[ -z "$char2" ]]; then
                # Pure ESC key pressed - now supported in both modes
                echo ""
                eval "$var_name='ESC'"
                return 0
            else
                # Escape sequence (F1, arrows, etc.) - consume and ignore
                read -rsn1 -t 0.1 char3 || true
                # Some sequences are longer (F5-F12)
                if [[ "$char3" == "1" || "$char3" == "2" ]]; then
                    read -rsn2 -t 0.1 || true
                fi
                continue
            fi
        fi

        # Handle Enter key
        if [[ "$char" == "" ]]; then
            echo ""
            eval "$var_name=\$input"
            return 0
        fi

        # Handle backspace
        if [[ "$char" == $'\x7f' || "$char" == $'\x08' ]]; then
            if [[ -n "$input" ]]; then
                input="${input%?}"
                printf "\b \b"
            fi
            continue
        fi

        # Only accept printable characters (numbers, letters, etc.)
        if [[ "$char" =~ ^[[:print:]]$ ]]; then
            input+="$char"
            echo -en "${GREEN}${char}${NC}"
        fi
    done
}

# Read input with ESC/back support
read_input_with_escape() {
    local prompt="$1"
    _read_filtered_input "${prompt}: " "READ_INPUT" "input"
}

# Read menu option (ESC returns "ESC" in MENU_INPUT)
read_menu_option() {
    _read_filtered_input "$1" "MENU_INPUT" "menu"
}

# Read general input (filters special keys, stores in READ_INPUT)
read_input() {
    _read_filtered_input "$1" "READ_INPUT" "input"
}

# ============================================================================
# PAGINATION SYSTEM - For displaying long lists with interactive commands
# ============================================================================

# Global variables for pagination
declare -g PAGER_LINES=()
declare -g PAGER_CURRENT_PAGE=0
declare -g PAGER_TOTAL_PAGES=0
declare -g PAGER_PAGE_SIZE=15
declare -g PAGER_FILTERED_LINES=()
declare -g PAGER_FILTER=""
declare -g PAGER_SELECTED_INDEX=-1
declare -g PAGER_SELECTABLE_ITEMS=()  # Maps: [0]=original_line [1]=original_line...
declare -g PAGER_SELECTED_ITEM=""  # Selected item content
declare -g PAGER_GLOBAL_ITEM_ID=0  # Global ID counter for items
declare -g -A PAGER_ITEM_IDS=()  # Maps global ID to selectable item

# Initialize pagination with content
# Args: $1 = content (string with \n escapes)
_pager_init() {
    local content="$1"
    local page_size="${2:-15}"
    
    PAGER_PAGE_SIZE="$page_size"
    PAGER_LINES=()
    PAGER_CURRENT_PAGE=0
    PAGER_FILTER=""
    PAGER_SELECTED_INDEX=-1
    PAGER_SELECTABLE_ITEMS=()
    PAGER_SELECTED_ITEM=""
    PAGER_GLOBAL_ITEM_ID=0
    PAGER_ITEM_IDS=()
    
    # Process content to convert \n to actual newlines
    content=$(echo -e "$content")
    
    # Split content into lines
    while IFS= read -r line; do
        PAGER_LINES+=("$line")
    done <<< "$content"
    
    # Pre-scan to assign global IDs to selectable items
    local i
    for i in "${!PAGER_LINES[@]}"; do
        if [[ "${PAGER_LINES[$i]}" =~ ^[[:space:]]*-[[:space:]] ]]; then
            PAGER_ITEM_IDS[$PAGER_GLOBAL_ITEM_ID]="${PAGER_LINES[$i]}"
            ((PAGER_GLOBAL_ITEM_ID++))
        fi
    done
    
    # Calculate total pages
    local total_lines=${#PAGER_LINES[@]}
    PAGER_TOTAL_PAGES=$(( (total_lines + page_size - 1) / page_size ))
    [ "$PAGER_TOTAL_PAGES" -eq 0 ] && PAGER_TOTAL_PAGES=1
    
    _pager_apply_filter
}

# Apply current filter to lines
_pager_apply_filter() {
    PAGER_FILTERED_LINES=()
    
    if [ -z "$PAGER_FILTER" ]; then
        # No filter, use all lines
        PAGER_FILTERED_LINES=("${PAGER_LINES[@]}")
    else
        # Apply filter - use case-insensitive matching with grep for safety
        local i
        for i in "${!PAGER_LINES[@]}"; do
            # Use grep -i for case-insensitive substring search
            if echo "${PAGER_LINES[$i]}" | grep -qi "$(echo "$PAGER_FILTER" | sed 's/[]\/$*.^[]/\\&/g')" 2>/dev/null; then
                PAGER_FILTERED_LINES+=("${PAGER_LINES[$i]}")
            fi
        done
    fi
    
    # Recalculate total pages based on filtered lines
    local total_lines=${#PAGER_FILTERED_LINES[@]}
    PAGER_TOTAL_PAGES=$(( (total_lines + PAGER_PAGE_SIZE - 1) / PAGER_PAGE_SIZE ))
    [ "$PAGER_TOTAL_PAGES" -eq 0 ] && PAGER_TOTAL_PAGES=1
    
    # Reset to first page
    PAGER_CURRENT_PAGE=0
}

# Display current page
_pager_display_page() {
    local start_line=$(( PAGER_CURRENT_PAGE * PAGER_PAGE_SIZE ))
    local end_line=$(( start_line + PAGER_PAGE_SIZE ))
    local i
    local -A page_item_ids  # Maps page-local item ID to global ID
    local page_item_count=0
    
    clear_screen
    if [ "$LANG_CHOICE" = "es" ]; then
        echo -e "$(tput bold)Centro de Control de Synex$(tput sgr0)"
    else
        echo -e "$(tput bold)Synex Control Center$(tput sgr0)"
    fi
    echo "---------------------------------------------------------------------------"
    
    # Show breadcrumb if not empty
    if [ ${#BREADCRUMB[@]} -gt 0 ]; then
        echo -e "${BLUE}$(breadcrumb_string)${NC}"
    fi
    echo ""
    
    # Show pagination info and commands with colors
    echo -e "${YELLOW}$(msg pager_page) $((PAGER_CURRENT_PAGE + 1))/$PAGER_TOTAL_PAGES${NC} | ${GREEN}n${NC}:$(msg pager_next_page)  ${GREEN}p${NC}:$(msg pager_prev_page)  ${GREEN}/${NC}:$(msg pager_filter)  ${GREEN}/-${NC}:$(msg pager_clear_filter)  ${GREEN}[NUM]${NC}:$(msg pager_select)  ${GREEN}b${NC}:$(msg pager_back)"
    if [ -n "$PAGER_FILTER" ]; then
        echo -e "${BLUE}$(msg pager_filter): $PAGER_FILTER${NC}"
    fi
    echo ""
    
    # Display lines for current page and number selectable items
    for (( i = start_line; i < end_line && i < ${#PAGER_FILTERED_LINES[@]}; i++ )); do
        local line="${PAGER_FILTERED_LINES[$i]}"
        # Check if line starts with "  - " (selectable item)
        if [[ "$line" =~ ^[[:space:]]*-[[:space:]] ]]; then
            # Find the global ID for this line
            local global_id
            for global_id in "${!PAGER_ITEM_IDS[@]}"; do
                if [ "${PAGER_ITEM_IDS[$global_id]}" = "$line" ]; then
                    # Remove "  - " prefix and show with indentation
                    local clean_line="${line#*- }"
                    echo -e "  ${GREEN}$global_id:${NC} $clean_line"
                    ((page_item_count++))
                    break
                fi
            done
        else
            echo -e "$line"
        fi
    done
    
    # Store page item map for selection
    PAGER_SELECTABLE_ITEMS=()
    for page_id in "${!page_item_ids[@]}"; do
        PAGER_SELECTABLE_ITEMS[$page_id]="${PAGER_ITEM_IDS[${page_item_ids[$page_id]}]}"
    done
}

# Interactive pagination viewer
# Returns: selected item in PAGER_SELECTED_INDEX, or -1 if exited
show_with_pager() {
    local content="$1"
    local page_size="${2:-15}"
    local cmd
    local next_page
    local prev_page
    
    _pager_init "$content" "$page_size" || return 1
    
    while true; do
        _pager_display_page || return 1
        
        # Read command
        read_menu_option "$(msg pager_command): " || return 1
        
        cmd="${MENU_INPUT:-}"
        
        case "$cmd" in
            n|N)
                # Next page
                next_page=$((PAGER_TOTAL_PAGES - 1))
                if [ "$PAGER_CURRENT_PAGE" -lt "$next_page" ]; then
                    PAGER_CURRENT_PAGE=$((PAGER_CURRENT_PAGE + 1))
                fi
                ;;
            p|P)
                # Previous page
                if [ "$PAGER_CURRENT_PAGE" -gt 0 ]; then
                    PAGER_CURRENT_PAGE=$((PAGER_CURRENT_PAGE - 1))
                fi
                ;;
            /*)
                # Filter - extract pattern after "/"
                local pattern="${cmd:1}"  # Remove leading /
                if [ "$pattern" = "-" ]; then
                    # Clear filter
                    PAGER_FILTER=""
                    _pager_apply_filter
                elif [ -n "$pattern" ]; then
                    # Apply filter
                    PAGER_FILTER="$pattern"
                    _pager_apply_filter
                    local result_count=${#PAGER_FILTERED_LINES[@]}
                    if [ "$result_count" -eq 0 ]; then
                        read -p "$(msg pager_no_results) '$pattern'. $(msg press_enter)"
                        PAGER_FILTER=""
                        _pager_apply_filter
                    fi
                else
                    # Just "/" - prompt for pattern
                    local pattern=""
                    read -p "$(msg pager_search_pattern): " pattern
                    if [ -n "$pattern" ]; then
                        PAGER_FILTER="$pattern"
                        _pager_apply_filter
                    fi
                fi
                ;;
            b|B|ESC)
                # Back
                PAGER_SELECTED_INDEX=-1
                return 0
                ;;
            *)
                # Check if it's a number (selection) - search in global item IDs
                if [[ "$cmd" =~ ^[0-9]+$ ]]; then
                    # Check if this item ID exists
                    if [ -n "${PAGER_ITEM_IDS[$cmd]:-}" ]; then
                        PAGER_SELECTED_ITEM="${PAGER_ITEM_IDS[$cmd]}"
                        return 0
                    fi
                fi
                ;;
        esac
    done
}

# ============================================================================
# BREADCRUMB NAVIGATION
# ============================================================================

# Global breadcrumb array
declare -a BREADCRUMB=()

# Set breadcrumb path (replaces entire path)
# Usage: breadcrumb_set "Synex" "Users" "Groups"
breadcrumb_set() {
    BREADCRUMB=("$@")
}

# Push item to breadcrumb
# Usage: breadcrumb_push "Groups"
breadcrumb_push() {
    BREADCRUMB+=("$1")
}

# Pop last item from breadcrumb
breadcrumb_pop() {
    if [ ${#BREADCRUMB[@]} -gt 0 ]; then
        unset 'BREADCRUMB[-1]'
    fi
}

# Clear breadcrumb
breadcrumb_clear() {
    BREADCRUMB=()
}

# Get breadcrumb as string (e.g., "Synex > Users > Groups")
# Last item is bold to indicate current location
breadcrumb_string() {
    local result=""
    local i
    local last_idx=$((${#BREADCRUMB[@]} - 1))
    for i in "${!BREADCRUMB[@]}"; do
        if [ -n "$result" ]; then
            if [ "$i" -eq "$last_idx" ]; then
                # Last item in bold
                result="$result${NC} > ${BLUE}$(tput bold)${BREADCRUMB[$i]}$(tput sgr0)"
            else
                result="$result${NC} > ${BLUE}${BREADCRUMB[$i]}"
            fi
        else
            if [ "$i" -eq "$last_idx" ]; then
                result="$(tput bold)${BREADCRUMB[$i]}$(tput sgr0)"
            else
                result="${BREADCRUMB[$i]}"
            fi
        fi
    done
    echo "$result"
}

# ============================================================================
# UI FUNCTIONS
# ============================================================================

show_header() {
    clear
    if [ "$LANG_CHOICE" = "es" ]; then
        echo -e "$(tput bold)Centro de Control de Synex$(tput sgr0)"
    else
        echo -e "$(tput bold)Synex Control Center$(tput sgr0)"
    fi
    echo "---------------------------------------------------------------------------"
    # Show breadcrumb if not empty
    if [ ${#BREADCRUMB[@]} -gt 0 ]; then
        echo -e "${BLUE}$(breadcrumb_string)${NC}"
    fi
    echo ""
}

clear_screen() {
    clear
}

# ============================================================================
# VALIDATION FUNCTIONS
# ============================================================================

validate_username() {
    local username="$1"

    if [[ ! $username =~ ^[a-z_][a-z0-9_-]*$ ]]; then
        print_error "$(msg invalid_username)"
        return 1
    fi

    if [ ${#username} -gt 32 ]; then
        print_error "$(msg username_too_long)"
        return 1
    fi

    return 0
}

validate_ip() {
    local ip="$1"

    if [[ $ip =~ ^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$ ]]; then
        return 0
    fi

    print_error "$(msg invalid_ip)"
    return 1
}

validate_hostname() {
    local hostname="$1"

    if [[ ! $hostname =~ ^[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(\.[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$ ]]; then
        print_error "$(msg invalid_hostname)"
        return 1
    fi

    return 0
}

# ============================================================================
# EXPORT FUNCTION
# ============================================================================

export_colors() {
    export RED YELLOW GREEN BLUE DIM NC
}

export_language() {
    export LANG_CHOICE
}

# ============================================================================
# USER DETAILS DISPLAY FUNCTION
# ============================================================================

# Display user information
# Args: $1 = username
show_user_info() {
    local username="$1"
    local user_info
    local uid gid comment home shell
    
    # Get user info from /etc/passwd
    user_info=$(getent passwd "$username")
    
    if [ -z "$user_info" ]; then
        print_error "$(msg user_not_found)"
        pause_execution
        return
    fi
    
    # Parse user info
    IFS=':' read -r username_f x uid gid comment home shell <<< "$user_info"
    
    # Get group info
    local group_name
    group_name=$(getent group "$gid" | cut -d: -f1)
    
    # Get groups this user belongs to
    local user_groups
    user_groups=$(groups "$username" 2>/dev/null | cut -d: -f2 | xargs)
    
    # Add to breadcrumb
    breadcrumb_push "$(msg bc_details_of) $username"

    while true; do
        show_header
        print_info "$(msg user_info_title)"
        echo ""
        echo -e "  ${GREEN}> $(msg user_info_username):${NC}  $(tput bold)$username_f$(tput sgr0)"
        echo ""
        echo -e "  ${YELLOW}|- $(msg user_info_uid):${NC}  $uid"
        echo -e "  ${YELLOW}|- $(msg user_info_gid):${NC}  $gid ($(tput bold)$group_name$(tput sgr0))"
        echo ""
        echo -e "  ${CYAN}|- $(msg user_info_fullname):${NC}  $(tput bold)$comment$(tput sgr0)"
        echo -e "  ${CYAN}|- $(msg user_info_home):${NC}  $(tput bold)$home$(tput sgr0)"
        echo -e "  ${CYAN}|- $(msg user_info_shell):${NC}  $(tput bold)$shell$(tput sgr0)"
        echo ""
        echo -e "  ${GREEN}'- $(msg user_info_groups):${NC}"

        if [ -n "$user_groups" ]; then
            local -a group_array=($user_groups)
            local items_per_col=5
            local num_items=${#group_array[@]}
            local num_cols=$(( (num_items + items_per_col - 1) / items_per_col ))

            local row
            for (( row = 0; row < items_per_col; row++ )); do
                local col
                for (( col = 0; col < num_cols; col++ )); do
                    local idx=$(( col * items_per_col + row ))
                    if [ "$idx" -lt "$num_items" ]; then
                        printf "     $(tput bold)*$(tput sgr0) %-18s" "${group_array[$idx]}"
                    fi
                done
                echo ""
            done
        fi
        echo ""
        echo "$(msg info_go_back)"

        read_menu_option ""
        # ESC or any input will exit
        break
    done

    breadcrumb_pop
}

# Display group information
# Args: $1 = groupname
show_group_info() {
    local groupname="$1"
    local group_info
    local gid members
    
    # Get group info from /etc/group
    group_info=$(getent group "$groupname")
    
    if [ -z "$group_info" ]; then
        print_error "$(msg group_not_found)"
        pause_execution
        return
    fi
    
    # Parse group info
    IFS=':' read -r groupname_f x gid members <<< "$group_info"
    
    # Add to breadcrumb
    breadcrumb_push "$(msg bc_details_of) $groupname"

    while true; do
        show_header
        print_info "$(msg group_info_title)"
        echo ""
        echo -e "  ${GREEN}> $(msg group_info_name):${NC}  $(tput bold)$groupname_f$(tput sgr0)"
        echo ""
        echo -e "  ${YELLOW}|- $(msg group_info_gid):${NC}  $(tput bold)$gid$(tput sgr0)"
        echo ""
        echo -e "  ${CYAN}'- $(msg group_info_members):${NC}"

        if [ -z "$members" ]; then
            echo "     $(tput bold)*$(tput sgr0) $(msg group_info_no_members)"
        else
            # Convert comma-separated to array
            local -a member_array
            IFS=',' read -ra member_array <<< "$members"

            # Calculate columns
            local items_per_col=5
            local num_items=${#member_array[@]}
            local num_cols=$(( (num_items + items_per_col - 1) / items_per_col ))

            # Build column layout
            local row
            for (( row = 0; row < items_per_col; row++ )); do
                local col
                for (( col = 0; col < num_cols; col++ )); do
                    local idx=$(( col * items_per_col + row ))
                    if [ "$idx" -lt "$num_items" ]; then
                        local member="${member_array[$idx]}"
                        member=$(echo "$member" | xargs)
                        printf "     $(tput bold)*$(tput sgr0) %-18s" "$member"
                    fi
                done
                echo ""
            done
        fi
        echo ""
        echo "$(msg info_go_back)"

        read_menu_option ""
        # ESC or any input will exit
        break
    done

    breadcrumb_pop
}

# ============================================================================
# END OF common.sh
# ============================================================================
