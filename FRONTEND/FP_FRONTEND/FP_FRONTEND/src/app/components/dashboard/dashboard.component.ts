import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterLink } from '@angular/router';
import { AuthService } from '../../services/auth.service';
import { User } from '../../models/auth.models';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.scss'
})
export class DashboardComponent implements OnInit {
  currentUser: User | null = null;

  constructor(
    private authService: AuthService,
    private router: Router
  ) {}

  ngOnInit(): void {
    // First check if user is already available
    this.currentUser = this.authService.getCurrentUser();
    console.log('Dashboard initial user:', this.currentUser); // Debug log
    
    // Subscribe to current user changes
    this.authService.currentUser$.subscribe(user => {
      console.log('Dashboard received user:', user); // Debug log
      this.currentUser = user;
      
      if (!user) {
        this.router.navigate(['/login']);
      }
    });
  }

  navigateToPatientManagement(): void {
    this.router.navigate(['/patient-management']);
  }

  logout(): void {
    this.authService.logout();
    this.router.navigate(['/login']);
  }

  getFullName(): string {
    if (this.currentUser && this.currentUser.firstname && this.currentUser.lastname) {
      return `${this.currentUser.firstname} ${this.currentUser.lastname}`;
    }
    console.log('getFullName - currentUser:', this.currentUser); // Debug log
    return '';
  }

  getRoleDisplayName(): string {
    if (this.currentUser && this.currentUser.role) {
      return this.currentUser.role.charAt(0).toUpperCase() + this.currentUser.role.slice(1);
    }
    console.log('getRoleDisplayName - currentUser:', this.currentUser); // Debug log
    return '';
  }
}